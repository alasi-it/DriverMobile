import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/trips_history/data/models/trips_counters_model.dart';

abstract class TripsHistoryRepo {
  Future<Either<Failure, TripsCountersModel>> getTripsCounters();
}
