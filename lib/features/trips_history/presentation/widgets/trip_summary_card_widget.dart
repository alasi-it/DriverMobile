import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/helper/date_time_helper.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/key_value_row.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_vehicle_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';

class TripSummaryCardWidget extends StatelessWidget {
  const TripSummaryCardWidget({super.key, required this.trip});

  final TripDetailsModel trip;

  /// e.g. ABC 1234 - Toyota Hilux 2023
  String _vehicleLabel(HomeTripVehicleModel? vehicle) {
    if (vehicle == null) return '-';
    final name = [
      vehicle.make,
      vehicle.model,
      vehicle.modelYear?.toString(),
    ].whereType<String>().where((part) => part.isNotEmpty).join(' ');
    final label = [
      vehicle.plateNumber ?? '',
      name,
    ].where((part) => part.isNotEmpty).join(' - ');
    return label.isEmpty ? '-' : label;
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.languageCode;
    final endedAt = trip.completedAt ?? trip.cancelledAt;

    return AppContainer(
      border: BorderDirectional(
        start: BorderSide(color: trip.status.color, width: 4.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.h,
        children: [
          Text(
            'trips_history.summary.title'.tr(),
            style: AppTextStyles.font16Bold,
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.final_status'.tr(),
            value: trip.status.labelKey.tr(),
            valueColor: trip.status.color,
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.scheduled_date'.tr(),
            value: DateTimeHelper.formatDate(trip.scheduledStart, locale),
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.scheduled_time'.tr(),
            value: DateTimeHelper.formatTime(trip.scheduledStart, locale),
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.actual_start_date'.tr(),
            value: DateTimeHelper.formatDate(trip.actualStartAt, locale),
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.actual_start_time'.tr(),
            value: DateTimeHelper.formatTime(trip.actualStartAt, locale),
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.end_date'.tr(),
            value: DateTimeHelper.formatDate(endedAt, locale),
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.end_time'.tr(),
            value: DateTimeHelper.formatTime(endedAt, locale),
          ),
          KeyValueRowWidget(
            title: 'trips_history.summary.vehicle'.tr(),
            value: _vehicleLabel(trip.vehicle),
          ),
        ],
      ),
    );
  }
}
