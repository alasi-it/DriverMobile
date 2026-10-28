import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/features/trips/data/models/cancellation_reason_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/domain/use_case/confirm_delivery_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/create_proof_directory_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/request_trip_cancellation_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/send_delivery_otp_use_case.dart';

abstract class TripsRepo {
  Future<Either<Failure, TripDetailsModel>> getTripDetails(String tripId);
  Future<Either<Failure, String>> startTrip(String tripId);
  Future<Either<Failure, List<CancellationReasonModel>>> getCancellationReasons(
    CancellationScope scope,
  );
  Future<Either<Failure, String>> requestTripCancellation(
    RequestTripCancellationUseCaseParams params,
  );
  Future<Either<Failure, String>> createProofDirectory(
    CreateProofDirectoryUseCaseParams params,
  );
  Future<Either<Failure, String>> sendDeliveryOtp(
    SendDeliveryOtpUseCaseParams params,
  );
  Future<Either<Failure, String>> confirmDelivery(
    ConfirmDeliveryUseCaseParams params,
  );
}
