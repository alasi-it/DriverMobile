part of 'home_trips_cubit.dart';

@immutable
sealed class HomeTripsState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class HomeTripsLoading extends HomeTripsState {}

final class HomeTripsLoaded extends HomeTripsState {
  final List<HomeTripModel> trips;

  HomeTripsLoaded(this.trips);

  @override
  List<Object?> get props => [trips];
}

final class HomeTripsError extends HomeTripsState {
  final String message;

  HomeTripsError(this.message);

  @override
  List<Object?> get props => [message];
}

final class HomeTripsLoadingMore extends HomeTripsState {}

final class HomeTripsLoadMoreError extends HomeTripsState {
  final String message;

  HomeTripsLoadMoreError(this.message);

  @override
  List<Object?> get props => [message];
}
