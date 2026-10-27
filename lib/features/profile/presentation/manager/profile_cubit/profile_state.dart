part of 'profile_cubit.dart';

@immutable
sealed class ProfileState extends Equatable {}

final class ProfileInitial extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class GetProfileLoadingState extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class GetProfileSuccessState extends ProfileState {
  final ProfileModel model;

  GetProfileSuccessState(this.model);

  @override
  List<Object?> get props => [model];
}

final class GetProfileErrorState extends ProfileState {
  final String errorMessage;

  GetProfileErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

final class UpdateProfileLoadingState extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class UpdateProfileSuccessState extends ProfileState {
  final ProfileModel model;

  UpdateProfileSuccessState(this.model);

  @override
  List<Object?> get props => [model];
}

final class UpdateProfileErrorState extends ProfileState {
  final String errorMessage;

  UpdateProfileErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

final class ChangePasswordLoadingState extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class ChangePasswordSuccessState extends ProfileState {
  final String msg;

  ChangePasswordSuccessState(this.msg);

  @override
  List<Object?> get props => [msg];
}

final class ChangePasswordErrorState extends ProfileState {
  final String errorMessage;

  ChangePasswordErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

final class FirstLoginResetPasswordLoadingState extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class FirstLoginResetPasswordSuccessState extends ProfileState {
  final String msg;

  FirstLoginResetPasswordSuccessState(this.msg);

  @override
  List<Object?> get props => [msg];
}

final class FirstLoginResetPasswordErrorState extends ProfileState {
  final String errorMessage;

  FirstLoginResetPasswordErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

final class UpdateImageProfileLoadingState extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class UpdateImageProfileSuccessState extends ProfileState {
  final DriverDocumentModel model;

  UpdateImageProfileSuccessState(this.model);

  @override
  List<Object?> get props => [model];
}

final class UpdateImageProfileErrorState extends ProfileState {
  final String errorMessage;

  UpdateImageProfileErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

final class ContactUsLoadingState extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class ContactUsSuccessState extends ProfileState {
  @override
  List<Object?> get props => [];
}

final class ContactUsErrorState extends ProfileState {
  final String errorMessage;

  ContactUsErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
