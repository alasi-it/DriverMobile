import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_request_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_stop_status_enum.dart';
import 'package:isnad_worker/core/utils/widgets/cards/request_route_card_widgets.dart';
import 'package:isnad_worker/core/utils/widgets/images/cached_image_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/status_badge_widget.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_cancellation_request_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_proof_file_model.dart';

class RequestHistoryCardWidget extends StatelessWidget {
  const RequestHistoryCardWidget({
    super.key,
    required this.stop,
    this.cancellationRequest,
  });

  final TripStopModel stop;

  /// Latest cancellation request matched to [stop] by its
  /// `transportationRequestId`.
  final TripCancellationRequestModel? cancellationRequest;

  @override
  Widget build(BuildContext context) {
    final cancellationRequest = this.cancellationRequest;
    final pickup = stop.pickup;
    final destination = stop.destination;
    final specialInstructions = stop.specialInstructions;
    final delivery = stop.delivery;
    final otpVerified = delivery?.otpVerified ?? false;
    final proofFiles = delivery?.proofFiles ?? const <TripStopProofFileModel>[];
    final hasProofOfDelivery = otpVerified || proofFiles.isNotEmpty;
    final deliveryNotes = delivery?.notes?.trim() ?? '';
    final passengers = 'trips.passengers_count'.tr(
      namedArgs: {'count': '${stop.numberOfPassengers}'},
    );

    return AppContainer(
      padding: EdgeInsets.all(16.w),
      borderRadius: BorderRadius.circular(20.r),
      border: BorderDirectional(
        start: BorderSide(color: stop.status.color, width: 4.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RequestCardHeader(
            orderId: stop.requestNumber,
            sequenceNumber: stop.sequence,
            subtitleLabel: '${stop.requestType.labelKey.tr()} : $passengers',
            badgeColor: stop.status.color,
            badgeLabelKey: stop.status.labelKey,
          ),
          SizedBox(height: 16.h),
          Divider(height: 1.h, color: AppColors.divider),
          SizedBox(height: 16.h),
          RouteAddressesRow(
            pickupLocationName: pickup?.locationName ?? '-',
            destinationLocationName: destination?.locationName ?? '-',
            pickupAddress: pickup?.address,
            destinationAddress: destination?.address,
          ),
          SizedBox(height: 16.h),
          const RouteConnector(),
          SizedBox(height: 16.h),
          RouteContactsRow(
            pickupContactPhone: pickup?.contactNumber,
            destinationContactPhone: destination?.contactNumber,
            pickupContactName: pickup?.contactName,
            destinationContactName: destination?.contactName,
          ),
          if (specialInstructions != null &&
              specialInstructions.isNotEmpty) ...[
            SizedBox(height: 16.h),
            _SpecialInstructions(text: specialInstructions),
          ],
          if (hasProofOfDelivery || deliveryNotes.isNotEmpty) ...[
            SizedBox(height: 16.h),
            AppContainer(
              padding: EdgeInsets.all(16.w),
              width: double.infinity,
              color: AppColors.neutralSurface,
              borderRadius: BorderRadius.circular(8.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16.h,
                children: [
                  if (hasProofOfDelivery)
                    _ProofOfDelivery(
                      otpVerified: otpVerified,
                      proofFiles: proofFiles,
                    ),
                  if (deliveryNotes.isNotEmpty)
                    _LabeledText(
                      label: 'trips.request_item.delivery_notes'.tr(),
                      text: deliveryNotes,
                    ),
                ],
              ),
            ),
          ],
          if (cancellationRequest != null) ...[
            SizedBox(height: 16.h),
            _CancellationRequest(request: cancellationRequest),
          ],
        ],
      ),
    );
  }
}

class _SpecialInstructions extends StatelessWidget {
  const _SpecialInstructions({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      color: AppColors.primarySurface,
      borderRadius: BorderRadius.circular(12.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          Text(
            'trips.request_item.special_instructions'.tr(),
            style: AppTextStyles.font12SemiBold.copyWith(
              color: AppColors.primaryForeground,
            ),
          ),
          Text(
            text,
            style: AppTextStyles.font13Regular.copyWith(
              color: AppColors.typographyBody,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProofOfDelivery extends StatelessWidget {
  const _ProofOfDelivery({required this.otpVerified, required this.proofFiles});

  final bool otpVerified;

  /// Shown instead of the OTP row when the stop was confirmed by photo.
  final List<TripStopProofFileModel> proofFiles;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        Text(
          'trips.request_item.proof_data'.tr(),
          style: AppTextStyles.font12Regular.copyWith(
            color: AppColors.typographySubtitle,
          ),
        ),
        if (proofFiles.isNotEmpty) ...[
          Text(
            'trips.request_item.proof_image_label'.tr(),
            style: AppTextStyles.font13Regular.copyWith(
              color: AppColors.typographyBody,
            ),
          ),
          for (final file in proofFiles)
            CachedImageWidget(
              key: ValueKey(file.fileId),
              imageUrl: file.imageUrl,
              cacheKey: file.fileId,
              fallbackFileId: file.fileId,
              height: 180.h,
              width: double.infinity,
              radius: 12.r,
            ),
        ] else if (otpVerified)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6.w,
            children: [
              Icon(
                Icons.check_circle_outline,
                size: 18.sp,
                color: AppColors.successForeground,
              ),
              Text(
                'trips.request_item.otp_verified'.tr(),
                style: AppTextStyles.font13Bold.copyWith(
                  color: AppColors.typographyBody,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _CancellationRequest extends StatelessWidget {
  const _CancellationRequest({required this.request});

  final TripCancellationRequestModel request;

  @override
  Widget build(BuildContext context) {
    final notes = request.notes?.trim() ?? '';
    final rejectionReason = request.rejectionReason?.trim() ?? '';

    return AppContainer(
      padding: EdgeInsets.all(16.w),
      width: double.infinity,
      color: AppColors.neutralSurface,
      borderRadius: BorderRadius.circular(8.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.h,
        children: [
          Row(
            spacing: 8.w,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2.h,
                  children: [
                    Text(
                      'trips.request_item.cancellation.title'.tr(),
                      style: AppTextStyles.font13Bold.copyWith(
                        color: AppColors.typographyBody,
                      ),
                    ),
                    if (request.requestNumber.isNotEmpty)
                      Text(
                        request.requestNumber,
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.typographySubtitle,
                        ),
                      ),
                  ],
                ),
              ),
              StatusBadgeWidget(
                color: request.status.color,
                labelKey: request.status.labelKey,
              ),
            ],
          ),
          if (request.reasonName.isNotEmpty)
            _LabeledText(
              label: 'trips.request_item.cancellation.reason'.tr(),
              text: request.reasonName,
            ),
          if (notes.isNotEmpty)
            _LabeledText(
              label: 'trips.request_item.cancellation.notes'.tr(),
              text: notes,
            ),
          if (rejectionReason.isNotEmpty)
            _LabeledText(
              label: 'trips.request_item.cancellation.rejection_reason'.tr(),
              text: rejectionReason,
              textColor: AppColors.errorForeground,
            ),
        ],
      ),
    );
  }
}

class _LabeledText extends StatelessWidget {
  const _LabeledText({required this.label, required this.text, this.textColor});

  final String label;
  final String text;

  /// Defaults to [AppColors.typographyBody].
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4.h,
      children: [
        Text(
          label,
          style: AppTextStyles.font12Regular.copyWith(
            color: AppColors.typographySubtitle,
          ),
        ),
        Text(
          text,
          style: AppTextStyles.font13Regular.copyWith(
            color: textColor ?? AppColors.typographyBody,
          ),
        ),
      ],
    );
  }
}
