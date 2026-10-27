import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

/// [call] takes the trip id.
class StartTripUseCase implements UseCase<String, String> {
  final TripsRepo repository;

  StartTripUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(String tripId) async {
    return await repository.startTrip(tripId);
  }
}
