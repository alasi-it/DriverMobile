import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/utils/widgets/layout/statpill_widget.dart';
import 'package:isnad_worker/features/trips_history/presentation/manager/trips_counters_cubit/trips_counters_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Completed / partially completed / cancelled counters of the history trips.
/// Shows `-` when the counters fail to load; pull-to-refresh on the list
/// re-fetches them.
class TripsCountersWidget extends StatelessWidget {
  const TripsCountersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripsCountersCubit, TripsCountersState>(
      builder: (context, state) {
        final counters = state is TripsCountersLoaded ? state.counters : null;

        return Skeletonizer(
          enabled: state is TripsCountersLoading,
          child: Row(
            spacing: 8.w,
            children: [
              Expanded(
                child: StatPillWidget(
                  value: '${counters?.completed ?? '-'}',
                  labelKey: 'trips_history.card.status.completed',
                  backgroundColor: AppColors.successContainerBackground,
                  color: AppColors.successForeground,
                ),
              ),
              Expanded(
                child: StatPillWidget(
                  value: '${counters?.partiallyCompleted ?? '-'}',
                  labelKey: 'trips_history.card.status.partially_completed',
                  backgroundColor: AppColors.warningSurface,
                  color: AppColors.warning2Color,
                ),
              ),
              Expanded(
                child: StatPillWidget(
                  value: '${counters?.cancelled ?? '-'}',
                  labelKey: 'trips_history.card.status.cancelled',
                  backgroundColor: AppColors.errorSurface,
                  color: AppColors.errorForeground,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
