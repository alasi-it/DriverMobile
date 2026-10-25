import 'package:isnad_worker/core/network/errors/exception.dart';
import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/remote_data_source_handler.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_notifications_use_case.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications(
    GetNotificationsParams params,
  );
  Future<int> getUnreadNotificationsCount();
  Future<void> markNotificationAsRead(String id);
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
    final response = await networkManager.get(
      url: NOTIFICATION_LIST_URL,
      query: {'UnRead': true, 'MaxResultCount': 1, 'SkipCount': 0},
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw ServerException.fromResponse(response);
    }

    final responseData = response.data;
    if (responseData is! Map<String, dynamic>) {
      throw ServerException('Unexpected response format');
    }

    return responseData['totalCount'] as int? ?? 0;
  }

  @override
  Future<void> markNotificationAsRead(String id) async {
    final response = await networkManager.post(
      url: NOTIFICATION_READ_URL,
      data: {'id': id},
    );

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
