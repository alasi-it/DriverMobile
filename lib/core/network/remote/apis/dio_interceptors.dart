import 'dart:async';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:isnad_worker/core/constant/app_config.dart';
import 'package:isnad_worker/core/network/local/cache/secure_storage.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/utils/auth/session_manager.dart';
import 'package:isnad_worker/features/auth/presentation/screens/login_email_screen.dart';

import '../../../utils/helper/app_locals.dart';
import '../../../utils/helper/app_toast.dart';
import '../../local/cache/cache_keys.dart';
import '../end_points.dart';
import 'hanlders/models/base_api_response_model.dart';
import 'hanlders/models/refresh_token_response_model.dart';

enum _RefreshStatus { success, rejected, failed }

typedef _RefreshResult = ({_RefreshStatus status, String? token});

class AppInterceptors extends Interceptor {
  AppInterceptors(this.dio);

  final Dio dio;
  static Future<_RefreshResult>? _ongoingRefresh;
  static bool _isLoggingOut = false;

  /// Login, register, OTP and refresh endpoints are anonymous: a 401 from
  /// them means bad credentials, not an expired session.
  static bool _isAuthRequest(RequestOptions options) {
    return options.uri.path.contains('/Authentication/');
  }

  static Future<_RefreshResult> _refreshAccessToken() async {
    if (_ongoingRefresh != null) {
      return _ongoingRefresh!;
    }
    _ongoingRefresh = _callRefreshEndpoint();
    try {
      return await _ongoingRefresh!;
    } finally {
      _ongoingRefresh = null;
    }
  }

  static Future<void> _clearAuthAndGoToLogin() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;
    try {
      final token = await SecureStorage.instance.read(CacheKeys.token);
      if (token == null) return;
      // Token is already invalid, so the push device can't be unregistered
      // here; just forget it locally so the next login re-registers.
      await SessionManager.clearTokens();
      AppNavigator.remove(const LoginEmailScreen());
    } finally {
      _isLoggingOut = false;
    }
  }

  static Future<_RefreshResult> _callRefreshEndpoint() async {
    const rejected = (status: _RefreshStatus.rejected, token: null);
    const failed = (status: _RefreshStatus.failed, token: null);

    final refreshToken = await SecureStorage.instance.read(
      CacheKeys.refreshtoken,
    );
    if (refreshToken == null || refreshToken.isEmpty) {
      return rejected;
    }

    final Response<dynamic> response;
    try {
      final refreshDio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
          validateStatus: (_) => true,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Accept-Language': AppLocales.activeLanguageCode,
            'X-Tenant-Id': AppConfig.xTenantId,
          },
        ),
      );

      response = await refreshDio.post<dynamic>(
        REFRESH_TOKEN_URL,
        data: {'refreshToken': refreshToken},
      );
    } catch (_) {
      return failed;
    }

    final statusCode = response.statusCode ?? 0;
    if (statusCode == 0 ||
        statusCode >= 500 ||
        statusCode == 408 ||
        statusCode == 429) {
      return failed;
    }
    if (statusCode < 200 || statusCode >= 300) {
      return rejected;
    }

    final BaseApiResponseModel<RefreshTokenResponseModel> result;
    try {
      final body = response.data;
      result = body is String
          ? BaseApiResponseModel.fromJson(
              body,
              (json) => RefreshTokenResponseModel.fromMap(json),
            )
          : BaseApiResponseModel.fromMap(
              body,
              (json) => RefreshTokenResponseModel.fromMap(json),
            );
    } catch (_) {
      return rejected;
    }

    final data = result.data;
    if (!result.isSuccess || data == null || !data.hasToken) {
      return rejected;
    }

    await SecureStorage.instance.write(CacheKeys.token, data.token!);
    if (data.hasRefreshToken) {
      await SecureStorage.instance.write(
        CacheKeys.refreshtoken,
        data.refreshToken!,
      );
    }

    return (status: _RefreshStatus.success, token: data.token);
  }

  Future<Response<dynamic>?> _retryWithFreshToken(
    RequestOptions options,
  ) async {
    if (_isAuthRequest(options)) return null;

    if (options.extra['__auth_retry'] == true) {
      await _clearAuthAndGoToLogin();
      return null;
    }

    final storedToken = await SecureStorage.instance.read(CacheKeys.token);
    String? freshToken;
    if (storedToken != null &&
        storedToken.isNotEmpty &&
        options.headers['Authorization'] != 'Bearer $storedToken') {
      freshToken = storedToken;
    } else {
      final result = await _refreshAccessToken();
      switch (result.status) {
        case _RefreshStatus.rejected:
          await _clearAuthAndGoToLogin();
          return null;
        case _RefreshStatus.failed:
          return null;
        case _RefreshStatus.success:
          freshToken = result.token;
      }
    }

    options.headers['Authorization'] = 'Bearer $freshToken';
    options.extra['__auth_retry'] = true;

    if (options.data is FormData) {
      options.data = (options.data as FormData).clone();
    }

    try {
      return await dio.fetch<dynamic>(options);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await _clearAuthAndGoToLogin();
      }
      rethrow;
    }
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final String? token = await SecureStorage.instance.read(CacheKeys.token);
    options.headers.addAll({
      'Accept': 'application/json',
      'Accept-Language': AppLocales.activeLanguageCode,
      'X-Tenant-Id': AppConfig.xTenantId,

      if (token != null && token.isNotEmpty && !_isAuthRequest(options))
        'Authorization': 'Bearer $token',
    });
    return handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    if (response.statusCode == 403) {
      return handler.next(response);
    }

    if (response.statusCode != 401) {
      return handler.next(response);
    }

    try {
      final retried = await _retryWithFreshToken(response.requestOptions);
      if (retried == null) {
        return handler.next(response);
      }
      return handler.resolve(retried);
    } on DioException catch (e) {
      return handler.reject(e);
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 403) {
      AppToast.error('failure.code.403'.tr());
      return handler.next(err);
    }

    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    try {
      final retried = await _retryWithFreshToken(err.requestOptions);
      if (retried == null) {
        return handler.next(err);
      }
      return handler.resolve(retried);
    } on DioException catch (e) {
      return handler.next(e);
    }
  }
}
