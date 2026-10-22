import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/profile_model.dart';
import 'package:isnad_worker/features/profile/domain/repo/profile_repo.dart';

import '../../../../core/usecase/usecase.dart';

class GetProfileUseCase implements UseCase<ProfileModel, NoParams> {
  final ProfileRepo repository;

  GetProfileUseCase({required this.repository});

  @override
  Future<Either<Failure, ProfileModel>> call(NoParams params) async {
    return await repository.getProfile();
  }
}
