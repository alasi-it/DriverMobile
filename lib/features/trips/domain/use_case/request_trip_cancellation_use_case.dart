import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

class RequestTripCancellationUseCase
    implements UseCase<String, RequestTripCancellationUseCaseParams> {
  final TripsRepo repository;

  RequestTripCancellationUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(
    RequestTripCancellationUseCaseParams params,
  ) async {
    return await repository.requestTripCancellation(params);
  }
}

class RequestTripCancellationUseCaseParams {
  final String tripId;
  final CancellationScope scope;
  final String? transportationRequestId;
  final String cancellationReasonId;
  final String? notes;

  RequestTripCancellationUseCaseParams({
    required this.tripId,
    required this.scope,
    required this.cancellationReasonId,
    this.transportationRequestId,
    this.notes,
  });

  /// [tripId] goes in the URL, not the body.
  Map<String, dynamic> toMap() {
    return {
      'scope': scope.name,
      'transportationRequestId': transportationRequestId,
      'cancellationReasonId': cancellationReasonId,
      'notes': notes,
    };
  }
}
