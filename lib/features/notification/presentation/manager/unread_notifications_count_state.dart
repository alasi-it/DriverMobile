part of 'unread_notifications_count_cubit.dart';

abstract class UnreadNotificationsCountState extends Equatable {}

class UnreadNotificationsCountInitial extends UnreadNotificationsCountState {
  @override
  List<Object?> get props => [];
}

class UnreadNotificationsCountSuccessState
    extends UnreadNotificationsCountState {
  final int count;

  UnreadNotificationsCountSuccessState(this.count);

  @override
  List<Object?> get props => [count];
}

class UnreadNotificationsCountFailureState
    extends UnreadNotificationsCountState {
  final String message;

  UnreadNotificationsCountFailureState(this.message);

  @override
  List<Object?> get props => [message];
}
