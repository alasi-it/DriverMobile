import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/network/local/network_info.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/repo_impl_callhandler.dart';
import 'package:isnad_worker/features/home/data/data_source/home_remote_data_source.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/repo/home_repo.dart';
import 'package:isnad_worker/features/home/domain/use_case/get_home_trips_use_case.dart';

class HomeRepoImp implements HomeRepo {
  final HomeRemoteDataSource homeRemoteDataSource;
  final NetworkInfo networkInfo;

  HomeRepoImp({required this.homeRemoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, List<HomeTripModel>>> getTrips(
    GetHomeTripsUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<List<HomeTripModel>>(networkInfo)(
      () async {
        return await homeRemoteDataSource.getTrips(params);
      },
    );
  }
}
