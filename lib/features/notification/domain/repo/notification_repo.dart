import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_notifications_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/register_push_device_use_case.dart';

abstract class NotificationRepo {
  Future<Either<Failure, List<NotificationModel>>> getNotifications(
    GetNotificationsParams params,
  );
  Future<Either<Failure, int>> getUnreadNotificationsCount();
  Future<Either<Failure, void>> markNotificationAsRead(String id);
  Future<Either<Failure, void>> markAllNotificationsAsRead();
  Future<Either<Failure, void>> registerPushDevice(
    RegisterPushDeviceParams params,
  );
  Future<Either<Failure, void>> unregisterPushDevice(String token);
}
