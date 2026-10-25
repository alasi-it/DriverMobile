part of 'trips_history_cubit.dart';

@immutable
sealed class TripsHistoryState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class TripsHistoryLoading extends TripsHistoryState {}

final class TripsHistoryLoaded extends TripsHistoryState {
  final List<HomeTripModel> trips;

  TripsHistoryLoaded(this.trips);

  @override
  List<Object?> get props => [trips];
}

final class TripsHistoryError extends TripsHistoryState {
  final String message;

  TripsHistoryError(this.message);

  @override
  List<Object?> get props => [message];
}

final class TripsHistoryLoadingMore extends TripsHistoryState {}

final class TripsHistoryLoadMoreError extends TripsHistoryState {
  final String message;

  TripsHistoryLoadMoreError(this.message);

  @override
  List<Object?> get props => [message];
}
