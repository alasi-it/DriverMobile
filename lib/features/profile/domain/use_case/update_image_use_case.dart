import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/profile/data/model/driver_document_model.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';
import 'package:mime/mime.dart';

import '../../../../core/usecase/usecase.dart';

class UpdateImageUseCase
    implements UseCase<DriverDocumentModel, UpdateImageUseCaseParams> {
  final ProfileRepo repository;

  UpdateImageUseCase({required this.repository});

  @override
  Future<Either<Failure, DriverDocumentModel>> call(
    UpdateImageUseCaseParams params,
  ) async {
    return await repository.updateProfileImage(params);
  }
}

class UpdateImageUseCaseParams {
  final File file;

  UpdateImageUseCaseParams({required this.file});

  Future<FormData> toFormData() async {
    final mimeType = lookupMimeType(file.path) ?? 'image/jpeg';

    return FormData.fromMap({
      'file': await MultipartFile.fromFile(
        file.path,
        filename: file.path.split(Platform.pathSeparator).last,
        contentType: MediaType.parse(mimeType),
      ),
    });
  }
}
