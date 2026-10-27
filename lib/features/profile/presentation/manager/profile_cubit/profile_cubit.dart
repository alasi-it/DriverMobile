import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/profile/data/model/driver_document_model.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/use_case/change_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/contact_us_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/first_login_reset_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/get_profile_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_image_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_profile_use_case.dart';
import 'package:meta/meta.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());
  ProfileModel userModel = ProfileModel();
  Future<void> getProfile() async {
    emit(GetProfileLoadingState());
    final result = await sl<GetProfileUseCase>()(NoParams());

    result.fold(
      (error) {
        emit(GetProfileErrorState(error.errMessage));
      },
      (model) {
        userModel = model;
        emit(GetProfileSuccessState(model));
      },
    );
  }

  Future<void> updateProfile({
    String? fullName,
    String? mobileCountryCode,
    String? mobileNumber,
    String? email,
  }) async {
    emit(UpdateProfileLoadingState());
    final result = await sl<UpdateProfileUseCase>()(
      UpdateProfileUseCaseParams(
        fullName: fullName,
        mobileCountryCode: mobileCountryCode,
        mobileNumber: mobileNumber,
        email: email,
      ),
    );

    result.fold(
      (error) {
        emit(UpdateProfileErrorState(error.errMessage));
      },
      (model) {
        getProfile();

        emit(UpdateProfileSuccessState(model));
      },
    );
  }

  Future<void> updateImageProfile({required File profilePicture}) async {
    emit(UpdateImageProfileLoadingState());
    final result = await sl<UpdateImageUseCase>()(
      UpdateImageUseCaseParams(file: profilePicture),
    );

    result.fold(
      (error) {
        emit(UpdateImageProfileErrorState(error.errMessage));
      },
      (model) {
        emit(UpdateImageProfileSuccessState(model));
        getProfile();
      },
    );
  }

  Future<void> contactUs({
    required String fullName,
    required String emailAddress,
    required String phoneNumber,
    required String subject,
    required String message,
  }) async {
    emit(ContactUsLoadingState());
    final result = await sl<ContactUsUseCase>()(
      ContactUsUseCaseParams(
        fullName: fullName,
        emailAddress: emailAddress,
        phoneNumber: phoneNumber,
        subject: subject,
        message: message,
      ),
    );

    result.fold(
      (error) => emit(ContactUsErrorState(error.errMessage)),
      (_) => emit(ContactUsSuccessState()),
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    emit(ChangePasswordLoadingState());
    final result = await sl<ChangePasswordUseCase>()(
      ChangePasswordUseCaseParams(
        currentPassword: currentPassword,
        newPassword: newPassword,
      ),
    );

    result.fold(
      (error) {
        emit(ChangePasswordErrorState(error.errMessage));
      },
      (msg) {
        getProfile();

        emit(ChangePasswordSuccessState(msg));
      },
    );
  }

  Future<void> firstLoginResetPassword({
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    emit(FirstLoginResetPasswordLoadingState());
    final result = await sl<FirstLoginResetPasswordUseCase>()(
      FirstLoginResetPasswordUseCaseParams(
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      ),
    );

    result.fold(
      (error) => emit(FirstLoginResetPasswordErrorState(error.errMessage)),
      (msg) => emit(FirstLoginResetPasswordSuccessState(msg)),
    );
  }
}
