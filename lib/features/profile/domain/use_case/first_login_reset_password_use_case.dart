import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';

import '../../../../core/usecase/usecase.dart';

class FirstLoginResetPasswordUseCase
    implements UseCase<String, FirstLoginResetPasswordUseCaseParams> {
  final ProfileRepo repository;

  FirstLoginResetPasswordUseCase({required this.repository});

  @override
  Future<Either<Failure, String>> call(
    FirstLoginResetPasswordUseCaseParams params,
  ) async {
    return await repository.firstLoginResetPassword(params);
  }
}

class FirstLoginResetPasswordUseCaseParams {
  final String newPassword;
  final String confirmNewPassword;

  FirstLoginResetPasswordUseCaseParams({
    required this.newPassword,
    required this.confirmNewPassword,
  });

  Map<String, dynamic> toMap() {
    return {
      'newPassword': newPassword,
      'confirmNewPassword': confirmNewPassword,
    };
  }
}
