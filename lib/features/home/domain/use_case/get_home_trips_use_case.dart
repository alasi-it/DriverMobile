import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/models/trips_filter_model.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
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
  final TripsFilterModel tripsFilter;
  final int skipCount;
  final int maxResultCount;

  GetHomeTripsUseCaseParams({
    this.scope = HomeTripScope.active,
    this.filter,
    this.tripsFilter = const TripsFilterModel(),
    this.skipCount = 0,
    this.maxResultCount = 10,
  });

  Map<String, dynamic> toMap() {
    return {
      'Scope': scope.queryValue,
      if (filter != null && filter!.isNotEmpty) 'Filter': filter,
      if (tripsFilter.status != null)
        'TripStatus': tripsFilter.status!.queryValue,
      if (tripsFilter.tripType != null)
        'TripType': tripsFilter.tripType!.queryValue,
      'SkipCount': skipCount,
      'MaxResultCount': maxResultCount,
    };
  }
}
