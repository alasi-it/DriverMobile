import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'trip_updates_state.dart';

/// App-wide signal that an action (start trip, cancel request, ...) changed a
/// trip, so screens listing trips can reload via a [BlocListener].
class TripUpdatesCubit extends Cubit<TripUpdatesState> {
  TripUpdatesCubit() : super(TripUpdatesInitial());

  int _version = 0;

  void tripUpdated(String tripId) =>
      emit(TripUpdated(tripId: tripId, version: ++_version));
}
