import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';

class MarkAllNotificationsAsReadUseCase implements UseCase<void, NoParams> {
  final NotificationRepo repository;

  MarkAllNotificationsAsReadUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.markAllNotificationsAsRead();
  }
}
