part of 'notification_settings_cubit.dart';

@immutable
sealed class NotificationSettingsState extends Equatable {}

final class NotificationSettingsInitial extends NotificationSettingsState {
  @override
  List<Object?> get props => [];
}

final class NotificationSettingsChanged extends NotificationSettingsState {
  @override
  List<Object?> get props => [];
}
