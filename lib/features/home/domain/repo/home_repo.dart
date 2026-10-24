import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/use_case/get_home_trips_use_case.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<HomeTripModel>>> getTrips(
    GetHomeTripsUseCaseParams params,
  );
}
