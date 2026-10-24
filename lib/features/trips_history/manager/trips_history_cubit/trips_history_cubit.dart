import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/use_case/get_home_trips_use_case.dart';

part 'trips_history_state.dart';

/// Same `GET /logistics/driver-app/trips` endpoint as home, with `Scope=history`.
class TripsHistoryCubit extends Cubit<TripsHistoryState> {
  TripsHistoryCubit() : super(TripsHistoryLoading());

  static const int _pageSize = 10;
  static const Duration _searchDebounce = Duration(milliseconds: 500);

  List<HomeTripModel> trips = [];
  bool hasMore = true;
  String filter = '';
  Timer? _searchTimer;

  bool get isLoadingMore => state is TripsHistoryLoadingMore;

  /// Re-fetches the first page with [text] as the `Filter` once typing pauses.
  void search(String text) {
    _searchTimer?.cancel();
    _searchTimer = Timer(_searchDebounce, () {
      final newFilter = text.trim();
      if (newFilter == filter) return;
      filter = newFilter;
      getTrips();
    });
  }

  Future<void> getTrips() async {
    final requestFilter = filter;
    emit(TripsHistoryLoading());
    final result = await sl<GetHomeTripsUseCase>()(
      GetHomeTripsUseCaseParams(
        scope: HomeTripScope.history,
        filter: requestFilter,
        maxResultCount: _pageSize,
      ),
    );
    // A newer search started while this one was in flight.
    if (isClosed || requestFilter != filter) return;

    result.fold((error) => emit(TripsHistoryError(error.errMessage)), (trips) {
      this.trips = trips;
      hasMore = trips.length >= _pageSize;
      emit(TripsHistoryLoaded(trips));
    });
  }

  Future<void> loadMore() async {
    if (!hasMore || state is TripsHistoryLoading || isLoadingMore) return;

    final requestFilter = filter;
    emit(TripsHistoryLoadingMore());
    final result = await sl<GetHomeTripsUseCase>()(
      GetHomeTripsUseCaseParams(
        scope: HomeTripScope.history,
        filter: requestFilter,
        skipCount: trips.length,
        maxResultCount: _pageSize,
      ),
    );
    if (isClosed || requestFilter != filter) return;

    result.fold((error) => emit(TripsHistoryLoadMoreError(error.errMessage)), (
      newTrips,
    ) {
      trips = [...trips, ...newTrips];
      hasMore = newTrips.length >= _pageSize;
      emit(TripsHistoryLoaded(trips));
    });
  }

  @override
  Future<void> close() {
    _searchTimer?.cancel();
    return super.close();
  }
}
