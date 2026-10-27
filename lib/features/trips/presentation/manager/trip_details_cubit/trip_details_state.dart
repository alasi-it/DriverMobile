part of 'trip_details_cubit.dart';

@immutable
sealed class TripDetailsState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class TripDetailsLoading extends TripDetailsState {}

final class TripDetailsLoaded extends TripDetailsState {
  final TripDetailsModel trip;

  TripDetailsLoaded(this.trip);

  @override
  List<Object?> get props => [trip];
}

final class TripDetailsError extends TripDetailsState {
  final String message;

  TripDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

final class StartTripLoading extends TripDetailsState {}

final class StartTripSuccess extends TripDetailsState {}

final class StartTripError extends TripDetailsState {
  final String message;

  StartTripError(this.message);

  @override
  List<Object?> get props => [message];
}
