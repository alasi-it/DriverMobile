part of 'delivery_confirmation_cubit.dart';

@immutable
sealed class DeliveryConfirmationState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class DeliveryConfirmationInitial extends DeliveryConfirmationState {}

final class DeliveryOtpSending extends DeliveryConfirmationState {}

final class DeliveryOtpSent extends DeliveryConfirmationState {}

final class DeliveryOtpSendError extends DeliveryConfirmationState {
  final String message;

  DeliveryOtpSendError(this.message);

  @override
  List<Object?> get props => [message];
}

final class DeliveryConfirmationLoading extends DeliveryConfirmationState {}

final class DeliveryConfirmationSuccess extends DeliveryConfirmationState {}

final class DeliveryConfirmationError extends DeliveryConfirmationState {
  final String message;

  DeliveryConfirmationError(this.message);

  @override
  List<Object?> get props => [message];
}
