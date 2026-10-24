import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/remote_data_source_handler.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/use_case/get_home_trips_use_case.dart';

abstract class HomeRemoteDataSource {
  Future<List<HomeTripModel>> getTrips(GetHomeTripsUseCaseParams params);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioHelper networkManager;

  HomeRemoteDataSourceImpl({required this.networkManager});

  @override
  Future<List<HomeTripModel>> getTrips(GetHomeTripsUseCaseParams params) async {
    final response = await RemoteDataSourceCallHandler()
        .call<List<HomeTripModel>>(
          () =>
              networkManager.get(url: DRIVER_TRIPS_URL, query: params.toMap()),
          (json) => (json as List)
              .map((e) => HomeTripModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

    return response.data ?? [];
  }
}
