import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';

import '../../../../core/usecase/usecase.dart';

class UpdateImageUseCase
    implements UseCase<ProfileModel, UpdateImageUseCaseParams> {
  final ProfileRepo repository;

  UpdateImageUseCase({required this.repository});

  @override
  Future<Either<Failure, ProfileModel>> call(
    UpdateImageUseCaseParams params,
  ) async {
    return await repository.updateProfileImage(params);
  }
}

class UpdateImageUseCaseParams {
  final File file;

  UpdateImageUseCaseParams({required this.file});

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      'file': await MultipartFile.fromFile(
        file.path,
        filename: file.path.split('/').last,
      ),
    });
  }
}
