import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/features/home/domain/use_case/get_home_trips_use_case.dart';

part 'home_trips_state.dart';

class HomeTripsCubit extends Cubit<HomeTripsState> {
  HomeTripsCubit() : super(HomeTripsLoading());

  static const int _pageSize = 10;

  List<HomeTripModel> trips = [];
  bool hasMore = true;
  HomeTripScope _scope = HomeTripScope.active;

  bool get isLoadingMore => state is HomeTripsLoadingMore;

  Future<void> getTrips({
    HomeTripScope scope = HomeTripScope.active,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && scope == _scope && trips.isNotEmpty) return;

    _scope = scope;
    emit(HomeTripsLoading());
    final result = await sl<GetHomeTripsUseCase>()(
      GetHomeTripsUseCaseParams(scope: scope, maxResultCount: _pageSize),
    );

    result.fold((error) => emit(HomeTripsError(error.errMessage)), (trips) {
      this.trips = trips;
      hasMore = trips.length >= _pageSize;
      emit(HomeTripsLoaded(trips));
    });
  }

  Future<void> loadMore() async {
    if (!hasMore || state is HomeTripsLoading || isLoadingMore) return;

    emit(HomeTripsLoadingMore());
    final result = await sl<GetHomeTripsUseCase>()(
      GetHomeTripsUseCaseParams(
        scope: _scope,
        skipCount: trips.length,
        maxResultCount: _pageSize,
      ),
    );

    result.fold((error) => emit(HomeTripsLoadMoreError(error.errMessage)), (
      newTrips,
    ) {
      trips = [...trips, ...newTrips];
      hasMore = newTrips.length >= _pageSize;
      emit(HomeTripsLoaded(trips));
    });
  }
}
