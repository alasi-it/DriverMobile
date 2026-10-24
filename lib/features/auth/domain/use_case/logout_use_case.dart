import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';

import '../../../../core/usecase/usecase.dart';
import '../repo/auth_repo.dart';

class LogoutUseCase implements UseCase<void, LogoutUseCaseParams> {
  final AuthRepo repository;

  LogoutUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(LogoutUseCaseParams params) async {
    return await repository.logout(params);
  }
}

class LogoutUseCaseParams {
  final String refreshToken;

  LogoutUseCaseParams({required this.refreshToken});

  Map<String, dynamic> toHeaders() {
    return {'X-Refresh-Token': refreshToken};
  }
}
