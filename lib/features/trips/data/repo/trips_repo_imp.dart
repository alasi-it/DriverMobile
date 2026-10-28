import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/network/local/network_info.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/repo_impl_callhandler.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/features/trips/data/data_source/trips_remote_data_source.dart';
import 'package:isnad_worker/features/trips/data/models/cancellation_reason_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';
import 'package:isnad_worker/features/trips/domain/use_case/confirm_delivery_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/create_proof_directory_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/request_trip_cancellation_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/send_delivery_otp_use_case.dart';

class TripsRepoImp implements TripsRepo {
  final TripsRemoteDataSource tripsRemoteDataSource;
  final NetworkInfo networkInfo;

  TripsRepoImp({
    required this.tripsRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, TripDetailsModel>> getTripDetails(
    String tripId,
  ) async {
    return await RepoImplCallHandler<TripDetailsModel>(networkInfo)(() async {
      return await tripsRemoteDataSource.getTripDetails(tripId);
    });
  }

  @override
  Future<Either<Failure, String>> startTrip(String tripId) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await tripsRemoteDataSource.startTrip(tripId);
    });
  }

  @override
  Future<Either<Failure, List<CancellationReasonModel>>> getCancellationReasons(
    CancellationScope scope,
  ) async {
    return await RepoImplCallHandler<List<CancellationReasonModel>>(
      networkInfo,
    )(() async {
      return await tripsRemoteDataSource.getCancellationReasons(scope);
    });
  }

  @override
  Future<Either<Failure, String>> requestTripCancellation(
    RequestTripCancellationUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await tripsRemoteDataSource.requestTripCancellation(params);
    });
  }

  @override
  Future<Either<Failure, String>> createProofDirectory(
    CreateProofDirectoryUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await tripsRemoteDataSource.createProofDirectory(params);
    });
  }

  @override
  Future<Either<Failure, String>> sendDeliveryOtp(
    SendDeliveryOtpUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await tripsRemoteDataSource.sendDeliveryOtp(params);
    });
  }

  @override
  Future<Either<Failure, String>> confirmDelivery(
    ConfirmDeliveryUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await tripsRemoteDataSource.confirmDelivery(params);
    });
  }
}
