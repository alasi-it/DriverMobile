import 'package:dio/dio.dart';
import 'package:isnad_worker/core/network/errors/exception.dart';
import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/remote_data_source_handler.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_notifications_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/register_push_device_use_case.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications(
    GetNotificationsParams params,
  );
  Future<int> getUnreadNotificationsCount();
  Future<void> markNotificationAsRead(String id);
  Future<void> markAllNotificationsAsRead();
  Future<void> registerPushDevice(RegisterPushDeviceParams params);
  Future<void> unregisterPushDevice(String token);
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final DioHelper networkManager;

  NotificationRemoteDataSourceImpl({required this.networkManager});

  @override
  Future<List<NotificationModel>> getNotifications(
    GetNotificationsParams params,
  ) async {
    final data = await RemoteDataSourceCallHandler()
        .call<List<NotificationModel>>(
          () => networkManager.get(
            url: NOTIFICATION_LIST_URL,
            query: params.toMap(),
          ),
          (json) => (json as List<dynamic>)
              .map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

    return data.data ?? (throw ServerException('Empty response'));
  }

  @override
  Future<int> getUnreadNotificationsCount() async {
    final data = await RemoteDataSourceCallHandler().call<int>(
      () => networkManager.get(url: NOTIFICATION_UNREAD_COUNT_URL),
      (json) => (json as Map<String, dynamic>)['count'] as int? ?? 0,
    );

    return data.data ?? 0;
  }

  @override
  Future<void> markNotificationAsRead(String id) async {
    final response = await networkManager.post(
      url: NOTIFICATION_READ_URL,
      data: {'id': id},
    );
    _ensureSuccess(response);
  }

  @override
  Future<void> markAllNotificationsAsRead() async {
    final response = await networkManager.post(url: NOTIFICATION_READ_ALL_URL);
    _ensureSuccess(response);
  }

  @override
  Future<void> registerPushDevice(RegisterPushDeviceParams params) async {
    final response = await networkManager.post(
      url: NOTIFICATION_PUSH_DEVICES_URL,
      data: params.toMap(),
    );
    _ensureSuccess(response);
  }

  @override
  Future<void> unregisterPushDevice(String token) async {
    final response = await networkManager.post(
      url: NOTIFICATION_PUSH_DEVICES_UNREGISTER_URL,
      data: {'token': token},
    );
    _ensureSuccess(response);
  }

  /// Read endpoints may answer with an empty body, so the envelope is only
  /// checked when one is returned.
  void _ensureSuccess(Response response) {
    if (response.statusCode == null || response.statusCode! >= 400) {
      throw ServerException.fromResponse(response);
    }
    if (response.data is Map<String, dynamic>) {
      final map = response.data as Map<String, dynamic>;
      final isSuccess = map['isSuccess'] as bool? ?? true;
      if (!isSuccess) {
        final errors = List<String>.from(map['errors'] ?? []);
        throw ServerException(errors.join(','));
      }
    }
  }
}
