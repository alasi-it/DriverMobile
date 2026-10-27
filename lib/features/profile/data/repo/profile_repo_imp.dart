import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/network/local/network_info.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/repo_impl_callhandler.dart';
import 'package:isnad_worker/core/services/social_auth_service.dart';
import 'package:isnad_worker/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:isnad_worker/features/profile/data/model/driver_document_model.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';
import 'package:isnad_worker/features/profile/domain/use_case/change_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/first_login_reset_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/contact_us_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_image_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_profile_use_case.dart';

class ProfileRepoImp implements ProfileRepo {
  final ProfileRemoteDataSource profileRemoteDataSource;
  final NetworkInfo networkInfo;
  final SocialAuthService socialAuthService;

  ProfileRepoImp({
    required this.profileRemoteDataSource,
    required this.networkInfo,
    required this.socialAuthService,
  });

  @override
  Future<Either<Failure, ProfileModel>> getProfile() async {
    return await RepoImplCallHandler<ProfileModel>(networkInfo)(() async {
      return await profileRemoteDataSource.getProfile();
    });
  }

  @override
  Future<Either<Failure, ProfileModel>> updateProfile(
    UpdateProfileUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<ProfileModel>(networkInfo)(() async {
      return await profileRemoteDataSource.updateProfile(params);
    });
  }

  @override
  Future<Either<Failure, String>> changePassword(
    ChangePasswordUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await profileRemoteDataSource.changePassword(params);
    });
  }

  @override
  Future<Either<Failure, String>> firstLoginResetPassword(
    FirstLoginResetPasswordUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await profileRemoteDataSource.firstLoginResetPassword(params);
    });
  }

  @override
  Future<Either<Failure, DriverDocumentModel>> updateProfileImage(
    UpdateImageUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<DriverDocumentModel>(networkInfo)(
      () async {
        return await profileRemoteDataSource.updateProfileImage(params);
      },
    );
  }

  @override
  Future<Either<Failure, String>> contactUs(
    ContactUsUseCaseParams params,
  ) async {
    return await RepoImplCallHandler<String>(networkInfo)(() async {
      return await profileRemoteDataSource.contactUs(params);
    });
  }
}
