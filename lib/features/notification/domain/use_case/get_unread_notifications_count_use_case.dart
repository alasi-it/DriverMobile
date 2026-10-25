import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';

class GetUnreadNotificationsCountUseCase implements UseCase<int, NoParams> {
  final NotificationRepo repository;

  GetUnreadNotificationsCountUseCase({required this.repository});

  @override
  Future<Either<Failure, int>> call(NoParams params) async {
    return await repository.getUnreadNotificationsCount();
  }
}
