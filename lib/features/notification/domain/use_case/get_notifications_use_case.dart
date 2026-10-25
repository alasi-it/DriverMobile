import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';

class GetNotificationsUseCase
    implements UseCase<List<NotificationModel>, GetNotificationsParams> {
  final NotificationRepo repository;

  GetNotificationsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<NotificationModel>>> call(
    GetNotificationsParams params,
  ) async {
    return await repository.getNotifications(params);
  }
}

class GetNotificationsParams {
  final int skipCount;
  final int maxResultCount;

  GetNotificationsParams({
    required this.skipCount,
    required this.maxResultCount,
  });

  Map<String, dynamic> toMap() => {
    'SkipCount': skipCount,
    'MaxResultCount': maxResultCount,
  };
}
