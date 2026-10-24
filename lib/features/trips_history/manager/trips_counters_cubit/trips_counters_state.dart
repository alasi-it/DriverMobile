part of 'trips_counters_cubit.dart';

@immutable
sealed class TripsCountersState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class TripsCountersLoading extends TripsCountersState {}

final class TripsCountersLoaded extends TripsCountersState {
  final TripsCountersModel counters;

  TripsCountersLoaded(this.counters);

  @override
  List<Object?> get props => [counters];
}

final class TripsCountersError extends TripsCountersState {
  final String message;

  TripsCountersError(this.message);

  @override
  List<Object?> get props => [message];
}
