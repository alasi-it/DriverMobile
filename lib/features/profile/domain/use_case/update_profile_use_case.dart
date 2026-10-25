import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';

import '../../../../core/usecase/usecase.dart';

class UpdateProfileUseCase
    implements UseCase<ProfileModel, UpdateProfileUseCaseParams> {
  final ProfileRepo repository;

  UpdateProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, ProfileModel>> call(
    UpdateProfileUseCaseParams params,
  ) async {
    return await repository.updateProfile(params);
  }
}

class UpdateProfileUseCaseParams {
  final String? fullName;
  final String? mobileCountryCode;
  final String? mobileNumber;
  final String? email;

  UpdateProfileUseCaseParams({
    this.fullName,
    this.mobileCountryCode,
    this.mobileNumber,
    this.email,
  });

  Map<String, dynamic> toMap() => {
    if (fullName != null) 'fullName': fullName,
    if (mobileCountryCode != null) 'mobileCountryCode': mobileCountryCode,
    if (mobileNumber != null) 'mobileNumber': mobileNumber,
    if (email != null) 'email': email,
  };
}
