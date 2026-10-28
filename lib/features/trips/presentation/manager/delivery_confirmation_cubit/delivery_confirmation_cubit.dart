import 'dart:io';

import 'package:dartz/dartz.dart' show Either;
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/file_management/domain/entities/file_tag.dart';
import 'package:isnad_worker/core/file_management/domain/use_case/upload_file_use_case.dart';
import 'package:isnad_worker/core/network/errors/failure.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/trips/domain/use_case/confirm_delivery_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/create_proof_directory_use_case.dart';
import 'package:isnad_worker/features/trips/domain/use_case/send_delivery_otp_use_case.dart';

part 'delivery_confirmation_state.dart';

/// Photo proof and OTP are independent flows; a stop uses exactly one of them.
class DeliveryConfirmationCubit extends Cubit<DeliveryConfirmationState> {
  DeliveryConfirmationCubit({
    required this.tripId,
    required this.transportationRequestId,
  }) : super(DeliveryConfirmationInitial());

  final String tripId;
  final String transportationRequestId;

  /// Creates the stop's proof directory, uploads [image] into it, then
  /// confirms the delivery with the uploaded file id.
  Future<void> confirmWithPhoto(File image) async {
    emit(DeliveryConfirmationLoading());

    final directoryId = _valueOrEmitError(
      await sl<CreateProofDirectoryUseCase>()(
        CreateProofDirectoryUseCaseParams(
          tripId: tripId,
          transportationRequestId: transportationRequestId,
        ),
      ),
    );
    if (directoryId == null) return;

    final file = _valueOrEmitError(
      await sl<UploadFileUseCase>()(
        UploadFileUseCaseParams(
          directoryId: directoryId,
          name: image.path.split(Platform.pathSeparator).last,
          filePath: image.path,
          fileTag: FileTag.other,
        ),
      ),
    );
    if (file == null) return;

    await _confirmDelivery(proofFileIds: [file.id]);
  }

  /// Sends the OTP to the recipient; called once when the sheet opens.
  Future<void> sendOtp() async {
    emit(DeliveryOtpSending());
    final result = await sl<SendDeliveryOtpUseCase>()(
      SendDeliveryOtpUseCaseParams(
        tripId: tripId,
        transportationRequestId: transportationRequestId,
      ),
    );

    result.fold(
      (error) => emit(DeliveryOtpSendError(error.errMessage)),
      (_) => emit(DeliveryOtpSent()),
    );
  }

  Future<void> confirmWithOtp(String code) => _confirmDelivery(code: code);

  Future<void> _confirmDelivery({
    String? code,
    List<String>? proofFileIds,
  }) async {
    emit(DeliveryConfirmationLoading());
    final result = await sl<ConfirmDeliveryUseCase>()(
      ConfirmDeliveryUseCaseParams(
        tripId: tripId,
        transportationRequestId: transportationRequestId,
        code: code,
        proofFileIds: proofFileIds,
      ),
    );

    result.fold(
      (error) => emit(DeliveryConfirmationError(error.errMessage)),
      (_) => emit(DeliveryConfirmationSuccess()),
    );
  }

  /// Unwraps [result], or emits [DeliveryConfirmationError] and returns null
  /// so a multi-step flow can stop at the first failed call.
  T? _valueOrEmitError<T>(Either<Failure, T> result) {
    return result.fold((error) {
      emit(DeliveryConfirmationError(error.errMessage));
      return null;
    }, (value) => value);
  }
}
