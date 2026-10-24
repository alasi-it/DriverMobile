import 'package:isnad_worker/core/network/errors/exception.dart';
import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/remote_data_source_handler.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';

abstract class TripsRemoteDataSource {
  Future<TripDetailsModel> getTripDetails(String tripId);
}

class TripsRemoteDataSourceImpl implements TripsRemoteDataSource {
  final DioHelper networkManager;

  TripsRemoteDataSourceImpl({required this.networkManager});

  @override
  Future<TripDetailsModel> getTripDetails(String tripId) async {
    final response = await RemoteDataSourceCallHandler().call<TripDetailsModel>(
      () => networkManager.get(url: driverTripDetailsUrl(tripId)),
      (json) => TripDetailsModel.fromJson(json as Map<String, dynamic>),
    );

    return response.data ?? (throw ServerException('Empty response'));
  }
}
