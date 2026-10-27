part of 'trip_cancellation_cubit.dart';

@immutable
sealed class TripCancellationState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class CancellationReasonsLoading extends TripCancellationState {}

final class CancellationReasonsLoaded extends TripCancellationState {
  final List<CancellationReasonModel> reasons;

  CancellationReasonsLoaded(this.reasons);

  @override
  List<Object?> get props => [reasons];
}

final class CancellationReasonsError extends TripCancellationState {
  final String message;

  CancellationReasonsError(this.message);

  @override
  List<Object?> get props => [message];
}

final class RequestCancellationLoading extends TripCancellationState {}

final class RequestCancellationSuccess extends TripCancellationState {}

final class RequestCancellationError extends TripCancellationState {
  final String message;

  RequestCancellationError(this.message);

  @override
  List<Object?> get props => [message];
}
