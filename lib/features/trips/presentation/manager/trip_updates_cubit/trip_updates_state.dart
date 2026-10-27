part of 'trip_updates_cubit.dart';

@immutable
sealed class TripUpdatesState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class TripUpdatesInitial extends TripUpdatesState {}

final class TripUpdated extends TripUpdatesState {
  final String tripId;

  /// Makes every update a new state, so updating the same trip twice still
  /// reaches the listeners.
  final int version;

  TripUpdated({required this.tripId, required this.version});

  @override
  List<Object?> get props => [tripId, version];
}
