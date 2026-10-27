import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/trips/data/models/cancellation_reason_model.dart';
import 'package:isnad_worker/features/trips/domain/use_case/get_cancellation_reasons_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/request_trip_cancellation_use_case.dart';

part 'trip_cancellation_state.dart';

class TripCancellationCubit extends Cubit<TripCancellationState> {
  TripCancellationCubit() : super(CancellationReasonsLoading());

  List<CancellationReasonModel> reasons = [];

  Future<void> getCancellationReasons(CancellationScope scope) async {
    emit(CancellationReasonsLoading());
    final result = await sl<GetCancellationReasonsUseCase>()(scope);

    result.fold((error) => emit(CancellationReasonsError(error.errMessage)), (
      list,
    ) {
      reasons = list;
      emit(CancellationReasonsLoaded(list));
    });
  }

  Future<void> requestCancellation({
    required String tripId,
    required CancellationScope scope,
    required String cancellationReasonId,
    String? transportationRequestId,
    String? notes,
  }) async {
    emit(RequestCancellationLoading());
    final result = await sl<RequestTripCancellationUseCase>()(
      RequestTripCancellationUseCaseParams(
        tripId: tripId,
        scope: scope,
        transportationRequestId: transportationRequestId,
        cancellationReasonId: cancellationReasonId,
        notes: notes,
      ),
    );

    result.fold(
      (error) => emit(RequestCancellationError(error.errMessage)),
      (_) => emit(RequestCancellationSuccess()),
    );
  }
}
