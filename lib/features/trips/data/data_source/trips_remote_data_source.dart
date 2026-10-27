import 'package:isnad_worker/core/network/errors/exception.dart';
import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/remote_data_source_handler.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/features/trips/data/models/cancellation_reason_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/domain/use_case/request_trip_cancellation_use_case.dart';

abstract class TripsRemoteDataSource {
  Future<TripDetailsModel> getTripDetails(String tripId);
  Future<String> startTrip(String tripId);
  Future<List<CancellationReasonModel>> getCancellationReasons(
    CancellationScope scope,
  );
  Future<String> requestTripCancellation(
    RequestTripCancellationUseCaseParams params,
  );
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

  @override
  Future<String> startTrip(String tripId) async {
    await RemoteDataSourceCallHandler().call<String>(
      () => networkManager.put(url: startTripUrl(tripId)),
      (json) => json.toString(),
    );
    return 'success';
  }

  @override
  Future<List<CancellationReasonModel>> getCancellationReasons(
    CancellationScope scope,
  ) async {
    final response = await RemoteDataSourceCallHandler()
        .call<List<CancellationReasonModel>>(
          () => networkManager.get(
            url: CANCELLATION_REASONS_URL,
            query: {'scope': scope.name},
          ),
          (json) => (json as List)
              .map(
                (e) =>
                    CancellationReasonModel.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        );

    return response.data ?? [];
  }

  @override
  Future<String> requestTripCancellation(
    RequestTripCancellationUseCaseParams params,
  ) async {
    await RemoteDataSourceCallHandler().call<String>(
      () => networkManager.post(
        url: tripCancellationRequestsUrl(params.tripId),
        data: params.toMap(),
      ),
      (json) => json.toString(),
    );
    return 'success';
  }
}
