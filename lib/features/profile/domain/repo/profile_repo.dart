import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/profile/data/model/driver_document_model.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/use_case/change_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/contact_us_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/first_login_reset_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_image_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_profile_use_case.dart';

abstract class ProfileRepo {
  Future<Either<Failure, ProfileModel>> getProfile();
  Future<Either<Failure, ProfileModel>> updateProfile(
    UpdateProfileUseCaseParams params,
  );
  Future<Either<Failure, String>> changePassword(
    ChangePasswordUseCaseParams params,
  );
  Future<Either<Failure, String>> firstLoginResetPassword(
    FirstLoginResetPasswordUseCaseParams params,
  );
  Future<Either<Failure, DriverDocumentModel>> updateProfileImage(
    UpdateImageUseCaseParams params,
  );
  Future<Either<Failure, String>> contactUs(ContactUsUseCaseParams params);
}
