import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/network/local/network_info.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/repo_impl_callhandler.dart';
import 'package:isnad_worker/features/notification/data/data_source/notification_remote_data_source.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_notifications_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/register_push_device_use_case.dart';

class NotificationRepoImpl implements NotificationRepo {
  final NotificationRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  NotificationRepoImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<NotificationModel>>> getNotifications(
    GetNotificationsParams params,
  ) async {
    return await RepoImplCallHandler<List<NotificationModel>>(networkInfo)(
      () async {
        return await remoteDataSource.getNotifications(params);
      },
    );
  }

  @override
  Future<Either<Failure, int>> getUnreadNotificationsCount() async {
    return await RepoImplCallHandler<int>(networkInfo)(() async {
      return await remoteDataSource.getUnreadNotificationsCount();
    });
  }

  @override
  Future<Either<Failure, void>> markNotificationAsRead(String id) async {
    return await RepoImplCallHandler<void>(networkInfo)(() async {
      return await remoteDataSource.markNotificationAsRead(id);
    });
  }

  @override
  Future<Either<Failure, void>> markAllNotificationsAsRead() async {
    return await RepoImplCallHandler<void>(networkInfo)(() async {
      return await remoteDataSource.markAllNotificationsAsRead();
    });
  }

  @override
  Future<Either<Failure, void>> registerPushDevice(
    RegisterPushDeviceParams params,
  ) async {
    return await RepoImplCallHandler<void>(networkInfo)(() async {
      return await remoteDataSource.registerPushDevice(params);
    });
  }

  @override
  Future<Either<Failure, void>> unregisterPushDevice(String token) async {
    return await RepoImplCallHandler<void>(networkInfo)(() async {
      return await remoteDataSource.unregisterPushDevice(token);
    });
  }
}
