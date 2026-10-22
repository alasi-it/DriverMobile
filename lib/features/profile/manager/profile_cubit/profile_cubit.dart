import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/auth/data/model/login_model/address_model.dart';
import 'package:isnad_worker/features/auth/data/model/login_model/contact_model.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/use_case/change_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/contact_us_use_case.dart';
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
    String? userId,
    String? name,
    String? email,
    String? phoneNumber,
    String? identityNumber,
    String? gender,
    File? profilePicture,
    List<AddressModel>? addresses,

    List<ContactModel>? contact,

    String? dateOfBirth,
  }) async {
    emit(UpdateProfileLoadingState());
    final result = await sl<UpdateProfileUseCase>()(
      UpdateProfileUseCaseParams(
        userId: userId,
        nameAr: name,
        email: email,
        phoneNumber: phoneNumber,
        gender: gender,
        dateOfBirth: dateOfBirth,
        profilePicture: profilePicture,
        identityNumber: identityNumber,
        addresses: addresses,
        contact: contact,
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
        getProfile();
        emit(UpdateImageProfileSuccessState(model));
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
}
