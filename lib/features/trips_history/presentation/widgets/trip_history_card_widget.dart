import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/vehicle_category_enum.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/stat_box_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/status_badge_widget.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';

class TripHistoryCardWidget extends StatelessWidget {
  const TripHistoryCardWidget({super.key, required this.trip, this.onTap});

  final HomeTripModel trip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.languageCode;
    final scheduledStart = trip.scheduledStart;
    final vehicle = trip.vehicle;
    final passengers =
        '${trip.knownPassengerTotal}${trip.hasUnknownPassengerCount ? '+' : ''}';

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: AppContainer(
          borderRadius: BorderRadius.circular(20.r),
          padding: EdgeInsets.all(16.w),
          border: BorderDirectional(
            start: BorderSide(color: trip.status.color, width: 4.w),
          ),
          child: Column(
            spacing: 12.h,
            children: [
              _Header(trip: trip),
              Row(
                children: [
                  Expanded(
                    child: _InfoChip(
                      icon: Icons.calendar_today_outlined,
                      label: scheduledStart == null
                          ? '-'
                          : DateFormat(
                              'dd MMMM, yyyy',
                              locale,
                            ).format(scheduledStart),
                    ),
                  ),
                  Expanded(
                    child: _InfoChip(
                      icon: Icons.access_time_rounded,
                      label: scheduledStart == null
                          ? '-'
                          : DateFormat(
                              'hh:mm a',
                              locale,
                            ).format(scheduledStart),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.directions_bus_filled_outlined,
                    size: 18.sp,
                    color: AppColors.typographySubtitle,
                  ),
                  SizedBox(width: 6.w),
                  Flexible(
                    child: Text(
                      vehicle == null
                          ? '-'
                          : '${vehicle.category.labelKey.tr()}, ${vehicle.plateNumber ?? ''}',
                      style: AppTextStyles.font13Regular.copyWith(
                        color: AppColors.typographyBody,
                      ),
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 12.w,
                children: [
                  Expanded(
                    child: StatBoxWidget(
                      value: trip.requestCount.toString(),
                      labelKey: 'trips_history.card.requests',
                      backgroundColor: AppColors.neutralSurface.withValues(
                        alpha: 0.5,
                      ),
                      valueColor: AppColors.typographyHeading,
                    ),
                  ),
                  Expanded(
                    child: StatBoxWidget(
                      value: passengers,
                      labelKey: 'trips_history.card.passengers',
                      backgroundColor: AppColors.primarySurface,
                      valueColor: AppColors.primaryText,
                    ),
                  ),
                ],
              ),
              _RequestsProgress(trip: trip),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.trip});

  final HomeTripModel trip;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                trip.tripNumber,
                style: AppTextStyles.font16Bold.copyWith(
                  color: AppColors.typographyHeading,
                ),
              ),
              Text(
                trip.tripType.labelKey.tr(),
                style: AppTextStyles.font12Regular.copyWith(
                  color: AppColors.typographySubtitle,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        StatusBadgeWidget(
          color: trip.status.color,
          labelKey: trip.status.labelKey,
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6.w,
      children: [
        Icon(icon, size: 16.sp, color: AppColors.typographySubtitle),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            style: AppTextStyles.font13Regular.copyWith(
              color: AppColors.typographyBody,
            ),
          ),
        ),
      ],
    );
  }
}

class _RequestsProgress extends StatelessWidget {
  const _RequestsProgress({required this.trip});

  final HomeTripModel trip;

  @override
  Widget build(BuildContext context) {
    final total = trip.requestCount;
    final completed = trip.deliveredCount;
    final progress = total == 0 ? 0.0 : (completed / total).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$completed/$total ${'trips_history.card.completed'.tr()}',
              style: AppTextStyles.font12SemiBold.copyWith(
                color: trip.status.color,
              ),
            ),
            Text(
              'trips_history.card.requests_progress'.tr(),
              style: AppTextStyles.font12Regular.copyWith(
                color: AppColors.typographySubtitle,
              ),
            ),
          ],
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6.h,
            backgroundColor: AppColors.neutralSurface,
            valueColor: AlwaysStoppedAnimation<Color>(trip.status.color),
          ),
        ),
      ],
    );
  }
}
