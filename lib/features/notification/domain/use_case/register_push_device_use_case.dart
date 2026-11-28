import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/notification/domain/repo/notification_repo.dart';

/// Sends this device's FCM token to the backend so it can push notifications
/// to the signed-in user.
class RegisterPushDeviceUseCase
    implements UseCase<void, RegisterPushDeviceParams> {
  final NotificationRepo repository;

  RegisterPushDeviceUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(RegisterPushDeviceParams params) async {
    return await repository.registerPushDevice(params);
  }
}

class RegisterPushDeviceParams {
  final String token;

  /// `android` or `ios`.
  final String platform;

  RegisterPushDeviceParams({required this.token, required this.platform});

  Map<String, dynamic> toMap() => {'token': token, 'platform': platform};
}
