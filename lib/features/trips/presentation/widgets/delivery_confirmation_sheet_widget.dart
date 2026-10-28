import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/utils/enums/pod_method_enum.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';
import 'package:isnad_worker/core/utils/validators/app_validators.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_divider_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';
import 'package:isnad_worker/features/trips/presentation/manager/delivery_confirmation_cubit/delivery_confirmation_cubit.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/delivery_confirmation_sheet_widgets.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/otp_verification_section_widget.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/photo_proof_section_widget.dart';

class DeliveryConfirmationSheetWidget extends StatelessWidget {
  const DeliveryConfirmationSheetWidget({
    super.key,
    required this.tripId,
    required this.stop,
    this.onDelivered,
  });

  final String tripId;
  final TripStopModel stop;
  final VoidCallback? onDelivered;

  /// Resolves to `true` when the delivery was confirmed before the sheet closed.
  static Future<bool> show(
    BuildContext context, {
    required String tripId,
    required TripStopModel stop,
  }) async {
    var delivered = false;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => DeliveryConfirmationSheetWidget(
        tripId: tripId,
        stop: stop,
        onDelivered: () => delivered = true,
      ),
    );
    return delivered;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = DeliveryConfirmationCubit(
          tripId: tripId,
          transportationRequestId: stop.transportationRequestId,
        );
        if (stop.podMethod == PodMethod.otpVerification) cubit.sendOtp();
        return cubit;
      },
      child: _DeliveryConfirmationSheetView(
        stop: stop,
        onDelivered: onDelivered,
      ),
    );
  }
}

class _DeliveryConfirmationSheetView extends StatefulWidget {
  const _DeliveryConfirmationSheetView({required this.stop, this.onDelivered});

  final TripStopModel stop;
  final VoidCallback? onDelivered;

  @override
  State<_DeliveryConfirmationSheetView> createState() =>
      _DeliveryConfirmationSheetViewState();
}

class _DeliveryConfirmationSheetViewState
    extends State<_DeliveryConfirmationSheetView> {
  final TextEditingController _otpController = TextEditingController();
  File? _proofImage;
  bool _isConfirmed = false;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _pickProofImage() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1280,
    );
    if (file == null || !mounted) return;
    setState(() => _proofImage = File(file.path));
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    final cubit = context.read<DeliveryConfirmationCubit>();
    switch (widget.stop.podMethod) {
      case PodMethod.otpVerification:
        final otpError = AppValidators.otp(_otpController.text);
        if (otpError != null) {
          AppToast.error(otpError);
          return;
        }
        cubit.confirmWithOtp(_otpController.text);
      case PodMethod.photoProof:
        if (_proofImage == null) {
          AppToast.error('trips.delivery_sheet.photo_required'.tr());
          return;
        }
        cubit.confirmWithPhoto(_proofImage!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeliveryConfirmationCubit, DeliveryConfirmationState>(
      listener: (context, state) {
        if (state is DeliveryConfirmationError) {
          AppToast.error(state.message);
        }
        if (state is DeliveryConfirmationSuccess) {
          widget.onDelivered?.call();
          setState(() => _isConfirmed = true);
        }
      },
      builder: (context, state) {
        final loading =
            state is DeliveryConfirmationLoading || state is DeliveryOtpSending;
        return SafeArea(
          child: AppContainer(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              top: 16.h,
              bottom: 16.h + MediaQuery.of(context).viewInsets.bottom,
            ),
            boxShadow: [AppDimensions.sheetShadow],
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16.h,
                children: [
                  DeliverySheetHeaderRow(
                    orderId: widget.stop.requestNumber,
                    podMethod: widget.stop.podMethod,
                  ),
                  CustomDivider(),
                  if (_isConfirmed)
                    const DeliveryConfirmationSuccessView()
                  else if (state is DeliveryOtpSendError)
                    ErrorWidgetWithMsg(
                      msg: state.message,
                      onRetry: context
                          .read<DeliveryConfirmationCubit>()
                          .sendOtp,
                    )
                  else ...[
                    ...switch (widget.stop.podMethod) {
                      PodMethod.otpVerification => [
                        OtpVerificationSection(
                          controller: _otpController,
                          onCompleted: () {},
                        ),
                      ],
                      PodMethod.photoProof => [
                        PhotoProofSection(
                          image: _proofImage,
                          uploading: loading,
                          onPick: loading ? null : _pickProofImage,
                        ),
                      ],
                    },
                    CustomButton(
                      title: 'trips.delivery_sheet.confirm_button'.tr(),
                      loading: loading,
                      onTap: _submit,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
