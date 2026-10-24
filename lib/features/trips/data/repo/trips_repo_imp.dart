import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/network/local/network_info.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/repo_impl_callhandler.dart';
import 'package:isnad_worker/features/trips/data/data_source/trips_remote_data_source.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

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
}
