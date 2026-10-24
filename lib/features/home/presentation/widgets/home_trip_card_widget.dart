import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/status_badge_widget.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/features/home/domain/enums/vehicle_category_enum.dart';

class HomeTripCardWidget extends StatelessWidget {
  const HomeTripCardWidget({super.key, required this.trip, this.onTap});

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
                    child: _StatBox(
                      value: passengers,
                      labelKey: 'home.trip_card.passengers',
                      backgroundColor: AppColors.primarySurface,
                      valueColor: AppColors.primaryText,
                    ),
                  ),
                  Expanded(
                    child: _StatBox(
                      value: trip.requestCount.toString(),
                      labelKey: 'home.trip_card.requests',
                      backgroundColor: AppColors.neutralSurface.withOpacity(
                        0.5,
                      ),
                      valueColor: AppColors.typographyHeading,
                    ),
                  ),
                ],
              ),
              if (trip.notes?.isNotEmpty ?? false)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        trip.notes!,
                        style: AppTextStyles.font13Regular.copyWith(
                          color: AppColors.typographySubtitle,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
              Divider(height: 1.h, color: AppColors.divider),
              // _TripTimeline(status: trip.status),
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

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.value,
    required this.labelKey,
    required this.backgroundColor,
    required this.valueColor,
  });

  final String value;
  final String labelKey;
  final Color backgroundColor;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      color: backgroundColor,
      boxShadow: [],
      borderRadius: BorderRadius.circular(14.r),
      child: Column(
        spacing: 2.h,
        children: [
          Text(
            value,
            style: AppTextStyles.font18Bold.copyWith(color: valueColor),
          ),
          Text(
            labelKey.tr(),
            style: AppTextStyles.font12Regular.copyWith(
              color: AppColors.typographySubtitle,
            ),
          ),
        ],
      ),
    );
  }
}

/// The trips API has no timeline, so progress is derived from [HomeTripStatus].
class _TripTimeline extends StatelessWidget {
  const _TripTimeline({required this.status});

  final HomeTripStatus status;

  static const _stepKeys = [
    'home.trip_card.timeline.shipped',
    'home.trip_card.timeline.loaded',
    'home.trip_card.timeline.on_the_way',
    'home.trip_card.timeline.arrived',
  ];

  int get _completedSteps {
    switch (status) {
      case HomeTripStatus.assigned:
        return 1;
      case HomeTripStatus.inProgress:
        return 3;
      case HomeTripStatus.completed:
      case HomeTripStatus.partiallyCompleted:
        return _stepKeys.length;
      case HomeTripStatus.cancelled:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final completedSteps = _completedSteps;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < _stepKeys.length; index++) ...[
          _StepNode(
            labelKey: _stepKeys[index],
            isCompleted: index < completedSteps,
          ),
          if (index != _stepKeys.length - 1)
            Expanded(
              child: _StepConnector(isCompleted: index + 1 < completedSteps),
            ),
        ],
      ],
    );
  }
}

class _StepNode extends StatelessWidget {
  const _StepNode({required this.labelKey, required this.isCompleted});

  final String labelKey;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StepDot(isCompleted: isCompleted),
        SizedBox(height: 8.h),
        Text(
          labelKey.tr(),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.font10Regular.copyWith(
            color: isCompleted
                ? AppColors.typographyBody
                : AppColors.typographySubtitle,
          ),
        ),
      ],
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({required this.isCompleted});

  final bool isCompleted;

  static double get _boxSize => 22.w;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _boxSize,
      height: _boxSize,
      child: Center(
        child: AppContainer(
          width: 22.w,
          height: 22.h,
          alignment: Alignment.center,
          padding: EdgeInsets.zero,
          shape: BoxShape.circle,
          color: AppColors.cardBackground,
          border: Border.all(
            color: isCompleted ? AppColors.primary700 : AppColors.border,
            width: 2.w,
          ),
          child: AppContainer(
            width: 16.w,
            height: 16.h,
            shape: BoxShape.circle,
            color: isCompleted ? AppColors.primary700 : AppColors.border,
          ),
        ),
      ),
    );
  }
}

class _StepConnector extends StatelessWidget {
  const _StepConnector({required this.isCompleted});

  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22.w,
      child: CustomPaint(
        size: Size.infinite,
        painter: _DottedLinePainter(
          color: isCompleted ? AppColors.primary700 : AppColors.border,
          dotRadius: 1.3.w,
          gap: 5.w,
        ),
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  _DottedLinePainter({
    required this.color,
    required this.dotRadius,
    required this.gap,
  });

  final Color color;
  final double dotRadius;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final y = size.height / 2;
    for (double x = dotRadius; x <= size.width - dotRadius; x += gap) {
      canvas.drawCircle(Offset(x, y), dotRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DottedLinePainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.dotRadius != dotRadius ||
      oldDelegate.gap != gap;
}
