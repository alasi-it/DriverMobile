import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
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
  });

  final TripStopModel stop;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    final pickup = stop.pickup;
    final destination = stop.destination;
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
          ),
          SizedBox(height: 16.h),
          const RouteConnector(),
          SizedBox(height: 16.h),
          RouteContactsRow(
            pickupContactName: pickup?.contactName ?? '-',
            pickupContactPhone: pickup?.contactNumber ?? '-',
            destinationContactName: destination?.contactName ?? '-',
            destinationContactPhone: destination?.contactNumber ?? '-',
          ),
          if (stop.canConfirmDelivery) ...[
            SizedBox(height: 16.h),
            Divider(height: 1.h, color: AppColors.divider),
            SizedBox(height: 16.h),
            _Actions(onConfirm: onConfirm),
          ],
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({this.onConfirm});

  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16.w,
      children: [
        Expanded(
          child: CustomButton(
            title: 'trips.request_item.confirm_delivery'.tr(),
            // icon: AppIcons.startActionIcon,
            bgColor: AppColors.primary700,
            textColor: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            onTap: onConfirm,
          ),
        ),
        // Expanded(٫
        //   child: CustomButton(
        //     title: 'trips.request_item.cancel_request'.tr(),
        //     icon: AppIcons.cancelIcon,
        //     bgColor: Colors.transparent,
        //     textColor: AppColors.errorColor,
        //     borderColor: AppColors.errorColor,
        //     borderRadius: BorderRadius.circular(12.r),
        //     onTap: onCancel,
        //   ),
        // ),
      ],
    );
  }
}
