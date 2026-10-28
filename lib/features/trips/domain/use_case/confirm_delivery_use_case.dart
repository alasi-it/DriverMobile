import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

class ConfirmDeliveryUseCase
    implements UseCase<String, ConfirmDeliveryUseCaseParams> {
  final TripsRepo repository;

  ConfirmDeliveryUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(
    ConfirmDeliveryUseCaseParams params,
  ) async {
    return await repository.confirmDelivery(params);
  }
}

class ConfirmDeliveryUseCaseParams {
  final String tripId;
  final String transportationRequestId;

  /// Set for OTP stops.
  final String? code;

  /// Set for photo-proof stops.
  final List<String>? proofFileIds;

  /// Optional; sent empty when the driver adds none.
  final String note;

  ConfirmDeliveryUseCaseParams({
    required this.tripId,
    required this.transportationRequestId,
    this.code,
    this.proofFileIds,
    this.note = '',
  });

  /// [tripId] and [transportationRequestId] go in the URL, not the body.
  Map<String, dynamic> toMap() {
    return {
      if (code != null) 'code': code,
      if (proofFileIds != null) 'proofFileIds': proofFileIds,
      'note': note,
    };
  }
}
