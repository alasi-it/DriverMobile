part of 'get_notifications_cubit.dart';

abstract class GetNotificationsState extends Equatable {}

class GetNotificationsInitial extends GetNotificationsState {
  @override
  List<Object?> get props => [];
}

class GetNotificationsLoadingState extends GetNotificationsState {
  @override
  List<Object?> get props => [];
}

class GetNotificationsLoadingMoreState extends GetNotificationsState {
  @override
  List<Object?> get props => [];
}

class GetNotificationsSuccessState extends GetNotificationsState {
  final List<NotificationModel> notifications;

  GetNotificationsSuccessState(this.notifications);

  @override
  List<Object?> get props => [notifications];
}

class GetNotificationsFailureState extends GetNotificationsState {
  final String message;

  GetNotificationsFailureState(this.message);

  @override
  List<Object?> get props => [message];
}

class GetNotificationsLoadMoreFailureState extends GetNotificationsState {
  final String message;

  GetNotificationsLoadMoreFailureState(this.message);

  @override
  List<Object?> get props => [message];
}

class GetNotificationsMarkingAllAsReadState extends GetNotificationsState {
  @override
  List<Object?> get props => [];
}

class GetNotificationsMarkAllAsReadFailureState extends GetNotificationsState {
  final String message;

  GetNotificationsMarkAllAsReadFailureState(this.message);

  @override
  List<Object?> get props => [message];
}
