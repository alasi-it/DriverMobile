import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/trip_request_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_stop_status_enum.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/cards/request_route_card_widgets.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';

class TransferRequestCardWidget extends StatelessWidget {
  const TransferRequestCardWidget({
    super.key,
    required this.stop,
    this.onConfirm,
    this.onCancel,
  });

  final TripStopModel stop;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final pickup = stop.pickup;
    final destination = stop.destination;
    final passengers = 'trips.passengers_count'.tr(
      namedArgs: {'count': '${stop.numberOfPassengers}'},
    );
    final canConfirm = stop.canStartDelivery && onConfirm != null;
    final canCancel = stop.canRequestCancellation && onCancel != null;
    final hasActions = canConfirm || canCancel;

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
          if (stop.status == TripStopStatus.delivered) ...[
            SizedBox(height: 16.h),
            Divider(height: 1.h, color: AppColors.divider),
            SizedBox(height: 16.h),
            const _DeliveredBanner(),
          ] else if (stop.isCancellationPending || hasActions) ...[
            SizedBox(height: 16.h),
            Divider(height: 1.h, color: AppColors.divider),
            SizedBox(height: 16.h),
            if (stop.isCancellationPending) const _CancellationPendingBanner(),
            if (stop.isCancellationPending && hasActions)
              SizedBox(height: 12.h),
            if (hasActions)
              _Actions(
                onConfirm: canConfirm ? onConfirm : null,
                onCancel: canCancel ? onCancel : null,
              ),
          ],
        ],
      ),
    );
  }
}

class _DeliveredBanner extends StatelessWidget {
  const _DeliveredBanner();

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
      color: AppColors.successContainerBackground,
      border: Border.all(color: AppColors.successBorder),
      borderRadius: BorderRadius.circular(12.r),
      boxShadow: [],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8.w,
        children: [
          Icon(
            Icons.check_circle_rounded,
            color: AppColors.successForeground,
            size: 20.sp,
          ),
          Text(
            'trips.request_item.delivery_confirmed'.tr(),
            style: AppTextStyles.font14SemiBold.copyWith(
              color: AppColors.successForeground,
            ),
          ),
        ],
      ),
    );
  }
}

class _CancellationPendingBanner extends StatelessWidget {
  const _CancellationPendingBanner();

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
      color: AppColors.warningSurface,
      border: Border.all(color: AppColors.warningBorder),
      borderRadius: BorderRadius.circular(12.r),
      boxShadow: [],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8.w,
        children: [
          Icon(
            Icons.hourglass_top_rounded,
            color: AppColors.warning2Color,
            size: 20.sp,
          ),
          Flexible(
            child: Text(
              'trips.request_item.cancellation_pending'.tr(),
              style: AppTextStyles.font14SemiBold.copyWith(
                color: AppColors.warning2Color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Each button is shown only when its callback is non-null.
class _Actions extends StatelessWidget {
  const _Actions({this.onConfirm, this.onCancel});

  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16.w,
      children: [
        if (onConfirm != null)
          Expanded(
            child: CustomButton(
              title: 'trips.request_item.confirm_delivery'.tr(),
              bgColor: AppColors.primary700,
              textColor: AppColors.white,
              padding: EdgeInsets.symmetric(vertical: 6.h),
              borderRadius: BorderRadius.circular(12.r),
              onTap: onConfirm,
            ),
          ),
        if (onCancel != null)
          Expanded(
            child: CustomButton(
              title: 'trips.request_item.cancel_request'.tr(),
              icon: AppIcons.cancelIcon,
              bgColor: Colors.transparent,
              textColor: AppColors.errorColor,
              padding: EdgeInsets.symmetric(vertical: 6.h),
              borderColor: AppColors.errorColor,
              borderRadius: BorderRadius.circular(12.r),
              onTap: onCancel,
            ),
          ),
      ],
    );
  }
}
