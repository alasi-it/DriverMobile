import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/trips_history/data/models/trips_counters_model.dart';
import 'package:isnad_worker/features/trips_history/domain/repo/trips_history_repo.dart';

class GetTripsCountersUseCase implements UseCase<TripsCountersModel, NoParams> {
  final TripsHistoryRepo repository;

  GetTripsCountersUseCase({required this.repository});

  @override
  Future<Either<Failure, TripsCountersModel>> call(NoParams params) async {
    return await repository.getTripsCounters();
  }
}
