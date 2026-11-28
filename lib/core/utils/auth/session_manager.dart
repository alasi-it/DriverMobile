import 'dart:async';

import 'package:isnad_worker/core/network/local/cache/cache_keys.dart';
import 'package:isnad_worker/core/network/local/cache/secure_storage.dart';
import 'package:isnad_worker/core/services/push_device_service.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/auth/domain/use_case/logout_use_case.dart';

class SessionManager {
  SessionManager._();

  static Future<bool> isLoggedIn() async {
    final token = await SecureStorage.instance.read(CacheKeys.token);
    return token != null && token.isNotEmpty;
  }

  static Future<void> startSession({
    required String? token,
    required String? refreshToken,
  }) async {
    await SecureStorage.instance.write(CacheKeys.token, token ?? '');
    await SecureStorage.instance.write(
      CacheKeys.refreshtoken,
      refreshToken ?? '',
    );

    unawaited(PushDeviceService.register(force: true));
  }

  static Future<void> signOut() async {
    await PushDeviceService.unregister();
    final refreshToken = await SecureStorage.instance.read(
      CacheKeys.refreshtoken,
    );
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await sl<LogoutUseCase>()(
        LogoutUseCaseParams(refreshToken: refreshToken),
      );
    }
    await clearTokens();
  }

  static Future<void> clearTokens() async {
    PushDeviceService.reset();
    await SecureStorage.instance.delete(CacheKeys.token);
    await SecureStorage.instance.delete(CacheKeys.refreshtoken);
  }
}
