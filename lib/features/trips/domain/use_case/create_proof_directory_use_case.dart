import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

/// Creates the stop's proof directory. Resolves to the directory id.
class CreateProofDirectoryUseCase
    implements UseCase<String, CreateProofDirectoryUseCaseParams> {
  final TripsRepo repository;

  CreateProofDirectoryUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(
    CreateProofDirectoryUseCaseParams params,
  ) async {
    return await repository.createProofDirectory(params);
  }
}

class CreateProofDirectoryUseCaseParams {
  final String tripId;
  final String transportationRequestId;

  CreateProofDirectoryUseCaseParams({
    required this.tripId,
    required this.transportationRequestId,
  });
}
