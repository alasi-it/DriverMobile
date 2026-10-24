import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/features/home/domain/repo/home_repo.dart';

class GetHomeTripsUseCase
    implements UseCase<List<HomeTripModel>, GetHomeTripsUseCaseParams> {
  final HomeRepo repository;

  GetHomeTripsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<HomeTripModel>>> call(
    GetHomeTripsUseCaseParams params,
  ) async {
    return await repository.getTrips(params);
  }
}

class GetHomeTripsUseCaseParams {
  final HomeTripScope scope;
  final String? filter;
  final int skipCount;
  final int maxResultCount;

  GetHomeTripsUseCaseParams({
    this.scope = HomeTripScope.active,
    this.filter,
    this.skipCount = 0,
    this.maxResultCount = 10,
  });

  Map<String, dynamic> toMap() {
    return {
      'Scope': scope.name,
      if (filter != null && filter!.isNotEmpty) 'Filter': filter,
      'SkipCount': skipCount,
      'MaxResultCount': maxResultCount,
    };
  }
}
