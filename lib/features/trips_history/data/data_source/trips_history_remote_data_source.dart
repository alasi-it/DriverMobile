import 'package:isnad_worker/core/network/errors/exception.dart';
import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/remote_data_source_handler.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/features/trips_history/data/models/trips_counters_model.dart';

abstract class TripsHistoryRemoteDataSource {
  Future<TripsCountersModel> getTripsCounters();
}

class TripsHistoryRemoteDataSourceImpl implements TripsHistoryRemoteDataSource {
  final DioHelper networkManager;

  TripsHistoryRemoteDataSourceImpl({required this.networkManager});

  @override
  Future<TripsCountersModel> getTripsCounters() async {
    final response = await RemoteDataSourceCallHandler()
        .call<TripsCountersModel>(
          () => networkManager.get(url: DRIVER_TRIPS_COUNTERS_URL),
          (json) => TripsCountersModel.fromJson(json as Map<String, dynamic>),
        );

    return response.data ?? (throw ServerException('Empty response'));
  }
}
