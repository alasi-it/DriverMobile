import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/domain/use_case/get_trip_details_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/start_trip_use_case.dart';

part 'trip_details_state.dart';

class TripDetailsCubit extends Cubit<TripDetailsState> {
  TripDetailsCubit() : super(TripDetailsLoading());

  TripDetailsModel? tripDetailsModel;

  Future<void> getTripDetails(String tripId) async {
    emit(TripDetailsLoading());
    final result = await sl<GetTripDetailsUseCase>()(tripId);

    result.fold((error) => emit(TripDetailsError(error.errMessage)), (trip) {
      tripDetailsModel = trip;
      emit(TripDetailsLoaded(trip));
    });
  }

  Future<void> startTrip(String tripId) async {
    emit(StartTripLoading());
    final result = await sl<StartTripUseCase>()(tripId);

    result.fold((error) => emit(StartTripError(error.errMessage)), (_) {
      emit(StartTripSuccess());
      getTripDetails(tripId);
    });
  }
}
