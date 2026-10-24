import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

/// [call] takes the trip id.
class GetTripDetailsUseCase implements UseCase<TripDetailsModel, String> {
  final TripsRepo repository;

  GetTripDetailsUseCase({required this.repository});

  @override
  Future<Either<Failure, TripDetailsModel>> call(String tripId) async {
    return await repository.getTripDetails(tripId);
  }
}
