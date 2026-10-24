import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/network/local/network_info.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/repo_impl_callhandler.dart';
import 'package:isnad_worker/features/trips_history/data/data_source/trips_history_remote_data_source.dart';
import 'package:isnad_worker/features/trips_history/data/models/trips_counters_model.dart';
import 'package:isnad_worker/features/trips_history/domain/repo/trips_history_repo.dart';

class TripsHistoryRepoImp implements TripsHistoryRepo {
  final TripsHistoryRemoteDataSource tripsHistoryRemoteDataSource;
  final NetworkInfo networkInfo;

  TripsHistoryRepoImp({
    required this.tripsHistoryRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, TripsCountersModel>> getTripsCounters() async {
    return await RepoImplCallHandler<TripsCountersModel>(networkInfo)(() async {
      return await tripsHistoryRemoteDataSource.getTripsCounters();
    });
  }
}
