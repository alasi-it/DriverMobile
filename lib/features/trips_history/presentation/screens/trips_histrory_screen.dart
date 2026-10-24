import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/utils/widgets/filters/custom_search_filed_with_filter_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/features/trips_history/manager/trips_counters_cubit/trips_counters_cubit.dart';
import 'package:isnad_worker/features/trips_history/manager/trips_history_cubit/trips_history_cubit.dart';
import 'package:isnad_worker/features/trips_history/presentation/widgets/trips_counters_widget.dart';
import 'package:isnad_worker/features/trips_history/presentation/widgets/trips_history_widget.dart';

class TripsHistoryScreen extends StatelessWidget {
  const TripsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => TripsCountersCubit()..getCounters()),
        BlocProvider(create: (_) => TripsHistoryCubit()..getTrips()),
      ],
      child: Scaffold(
        appBar: CustomAppBar(title: 'trips_history.Trips_History'.tr()),
        body: Padding(
          padding: AppPadding.symmetric(),
          child: Column(
            spacing: 32.h,
            children: [
              const TripsCountersWidget(),
              // Builder gives a context below the MultiBlocProvider.
              Builder(
                builder: (context) => CustomSearchFiledWithFilterWidget(
                  padding: EdgeInsets.only(bottom: 16.h),
                  onChanged: context.read<TripsHistoryCubit>().search,
                ),
              ),
              const Expanded(child: TripsHistoryWidget()),
            ],
          ),
        ),
      ),
    );
  }
}
