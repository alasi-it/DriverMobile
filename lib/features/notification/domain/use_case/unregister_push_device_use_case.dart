import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';

/// Removes this device's FCM token from the backend so the signed-out user
/// stops receiving push notifications on it. Param is the FCM token.
class UnregisterPushDeviceUseCase implements UseCase<void, String> {
  final NotificationRepo repository;

  UnregisterPushDeviceUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(String token) async {
    return await repository.unregisterPushDevice(token);
  }
}
