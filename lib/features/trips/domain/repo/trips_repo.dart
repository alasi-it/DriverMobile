import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';

abstract class TripsRepo {
  Future<Either<Failure, TripDetailsModel>> getTripDetails(String tripId);
}
