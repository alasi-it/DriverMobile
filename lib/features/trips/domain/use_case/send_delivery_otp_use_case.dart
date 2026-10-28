import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

/// Sends the delivery OTP to the stop's recipient.
class SendDeliveryOtpUseCase
    implements UseCase<String, SendDeliveryOtpUseCaseParams> {
  final TripsRepo repository;

  SendDeliveryOtpUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(
    SendDeliveryOtpUseCaseParams params,
  ) async {
    return await repository.sendDeliveryOtp(params);
  }
}

class SendDeliveryOtpUseCaseParams {
  final String tripId;
  final String transportationRequestId;

  SendDeliveryOtpUseCaseParams({
    required this.tripId,
    required this.transportationRequestId,
  });
}
