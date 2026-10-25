import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/trips_history/data/models/trips_counters_model.dart';
import 'package:isnad_worker/features/trips_history/domain/use_case/get_trips_counters_use_case.dart';

part 'trips_counters_state.dart';

class TripsCountersCubit extends Cubit<TripsCountersState> {
  TripsCountersCubit() : super(TripsCountersLoading());

  Future<void> getCounters() async {
    emit(TripsCountersLoading());
    final result = await sl<GetTripsCountersUseCase>()(NoParams());

    result.fold(
      (error) => emit(TripsCountersError(error.errMessage)),
      (counters) => emit(TripsCountersLoaded(counters)),
    );
  }
}
