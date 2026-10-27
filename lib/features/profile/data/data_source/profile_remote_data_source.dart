import 'package:easy_localization/easy_localization.dart';
import 'package:isnad_worker/core/network/errors/exception.dart';
import 'package:isnad_worker/core/network/remote/apis/dio_helper.dart';
import 'package:isnad_worker/core/network/remote/apis/hanlders/remote_data_source_handler.dart';
import 'package:isnad_worker/core/network/remote/end_points.dart';
import 'package:isnad_worker/features/profile/data/model/driver_document_model.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/use_case/change_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/contact_us_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/first_login_reset_password_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_image_use_case.dart';
import 'package:isnad_worker/features/profile/domain/use_case/update_profile_use_case.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();
  Future<ProfileModel> updateProfile(UpdateProfileUseCaseParams params);
  Future<DriverDocumentModel> updateProfileImage(
    UpdateImageUseCaseParams params,
  );
  Future<String> changePassword(ChangePasswordUseCaseParams params);
  Future<String> firstLoginResetPassword(
    FirstLoginResetPasswordUseCaseParams params,
  );
  Future<String> contactUs(ContactUsUseCaseParams params);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioHelper networkManager;

  ProfileRemoteDataSourceImpl({required this.networkManager});

  @override
  Future<ProfileModel> getProfile() async {
    final data = await RemoteDataSourceCallHandler().call<ProfileModel>(
      () => networkManager.get(url: PROFILE_URL),
      (json) => ProfileModel.fromMap(json),
    );

    // print(data.data);

    return data.data ?? (throw ServerException('Empty response'));
  }

  @override
  Future<ProfileModel> updateProfile(UpdateProfileUseCaseParams params) async {
    final response = await RemoteDataSourceCallHandler().call<ProfileModel>(
      () => networkManager.put(url: UPDATE_PROFILE_URL, data: params.toMap()),
      (json) => ProfileModel.fromMap(json),
    );
    // print(response);
    return response.data ?? (throw ServerException('Empty response'));
  }

  Future<String> changePassword(ChangePasswordUseCaseParams params) async {
    final data = await RemoteDataSourceCallHandler().call<String>(
      () => networkManager.post(url: CHANGE_PASSWORD_URL, data: params.toMap()),
      (json) => (json),
    );

    return 'change_password'.tr() ?? (throw ServerException('Empty response'));
  }

  @override
  Future<String> firstLoginResetPassword(
    FirstLoginResetPasswordUseCaseParams params,
  ) async {
    await RemoteDataSourceCallHandler().call<String>(
      () => networkManager.post(
        url: FIRST_LOGIN_RESET_PASSWORD_URL,
        data: params.toMap(),
      ),
      (json) => json.toString(),
    );
    return 'success';
  }

  @override
  Future<DriverDocumentModel> updateProfileImage(
    UpdateImageUseCaseParams params,
  ) async {
    final data = await params.toFormData();

    final response = await RemoteDataSourceCallHandler()
        .call<DriverDocumentModel>(
          () => networkManager.put(url: UPDATE_PROFILE_IMAGE_URL, data: data),
          (json) => DriverDocumentModel.fromMap(json),
        );
    return response.data ?? (throw ServerException('Empty response'));
  }

  @override
  Future<String> contactUs(ContactUsUseCaseParams params) async {
    await RemoteDataSourceCallHandler().call<String>(
      () => networkManager.post(url: CONTACT_US_URL, data: params.toMap()),
      (json) => json.toString(),
    );
    return 'success';
  }
}
