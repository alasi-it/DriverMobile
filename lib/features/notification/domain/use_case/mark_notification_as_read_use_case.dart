import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';

class MarkNotificationAsReadUseCase implements UseCase<void, String> {
  final NotificationRepo repository;

  MarkNotificationAsReadUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(String id) async {
    return await repository.markNotificationAsRead(id);
  }
}
