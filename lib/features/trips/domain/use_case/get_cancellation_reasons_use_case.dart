import 'package:dartz/dartz.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/features/trips/data/models/cancellation_reason_model.dart';
import 'package:isnad_worker/features/trips/domain/repo/trips_repo.dart';

/// [call] takes the scope the reasons apply to.
class GetCancellationReasonsUseCase
    implements UseCase<List<CancellationReasonModel>, CancellationScope> {
  final TripsRepo repository;

  GetCancellationReasonsUseCase({required this.repository});

  @override
  Future<Either<Failure, List<CancellationReasonModel>>> call(
    CancellationScope scope,
  ) async {
    return await repository.getCancellationReasons(scope);
  }
}
