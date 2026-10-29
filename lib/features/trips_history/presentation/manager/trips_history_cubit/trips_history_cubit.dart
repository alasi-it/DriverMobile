import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/core/utils/helper/throttler.dart';
import 'package:isnad_worker/core/utils/models/trips_filter_model.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/use_case/get_home_trips_use_case.dart';

part 'trips_history_state.dart';

class TripsHistoryCubit extends Cubit<TripsHistoryState> {
  TripsHistoryCubit() : super(TripsHistoryLoading());

  static const int _pageSize = 10;
  static const Duration _searchDebounce = Duration(milliseconds: 500);
  static const Duration _loadMoreThrottle = Duration(milliseconds: 500);

  List<HomeTripModel> trips = [];
  bool hasMore = true;
  String filter = '';
  TripsFilterModel tripsFilter = const TripsFilterModel();
  Timer? _searchTimer;
  final Throttler _loadMoreThrottler = Throttler(_loadMoreThrottle);

  bool get isLoadingMore => state is TripsHistoryLoadingMore;

  void search(String text) {
    _searchTimer?.cancel();
    _searchTimer = Timer(_searchDebounce, () {
      final newFilter = text.trim();
      if (newFilter == filter) return;
      filter = newFilter;
      getTrips();
    });
  }

  void applyFilter(TripsFilterModel newFilter) {
    if (newFilter == tripsFilter) return;
    tripsFilter = newFilter;
    getTrips();
  }

  void clearSearch() {
    _searchTimer?.cancel();
    filter = '';
  }

  Future<void> getTrips() async {
    final requestFilter = filter;
    final requestTripsFilter = tripsFilter;
    emit(TripsHistoryLoading());
    final result = await sl<GetHomeTripsUseCase>()(
      GetHomeTripsUseCaseParams(
        scope: HomeTripScope.history,
        filter: requestFilter,
        tripsFilter: requestTripsFilter,
        maxResultCount: _pageSize,
      ),
    );

    if (isClosed ||
        requestFilter != filter ||
        requestTripsFilter != tripsFilter) {
      return;
    }

    result.fold((error) => emit(TripsHistoryError(error.errMessage)), (trips) {
      this.trips = trips;
      hasMore = trips.length >= _pageSize;
      emit(TripsHistoryLoaded(trips));
    });
  }

  /// Called on every scroll frame near the end of the list, so requests are
  /// throttled to one per [_loadMoreThrottle].
  void loadMore() {
    if (!hasMore || state is TripsHistoryLoading || isLoadingMore) return;
    _loadMoreThrottler.run(_loadMore);
  }

  Future<void> _loadMore() async {
    final requestFilter = filter;
    final requestTripsFilter = tripsFilter;
    emit(TripsHistoryLoadingMore());
    final result = await sl<GetHomeTripsUseCase>()(
      GetHomeTripsUseCaseParams(
        scope: HomeTripScope.history,
        filter: requestFilter,
        tripsFilter: requestTripsFilter,
        skipCount: trips.length,
        maxResultCount: _pageSize,
      ),
    );
    if (isClosed ||
        requestFilter != filter ||
        requestTripsFilter != tripsFilter) {
      return;
    }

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
