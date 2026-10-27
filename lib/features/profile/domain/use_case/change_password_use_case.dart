import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';

import '../../../../core/usecase/usecase.dart';

class ChangePasswordUseCase
    implements UseCase<String, ChangePasswordUseCaseParams> {
  final ProfileRepo repository;

  ChangePasswordUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(
    ChangePasswordUseCaseParams params,
  ) async {
    return await repository.changePassword(params);
  }
}

class ChangePasswordUseCaseParams {
  final String? currentPassword;
  final String? newPassword;

  ChangePasswordUseCaseParams({this.currentPassword, this.newPassword});

  Map<String, dynamic> toMap() {
    return {
      if (currentPassword != null) 'currentPassword': currentPassword,
      if (newPassword != null) 'newPassword': newPassword,
      if (newPassword != null) 'confirmNewPassword': newPassword,
    };
  }
}
