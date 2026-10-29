import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/core/utils/widgets/filters/custom_search_filed_with_filter_widget.dart';
import 'package:isnad_worker/core/utils/widgets/filters/trips_filter_sheet_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/features/trips/presentation/manager/trip_updates_cubit/trip_updates_cubit.dart';
import 'package:isnad_worker/features/trips_history/presentation/manager/trips_counters_cubit/trips_counters_cubit.dart';
import 'package:isnad_worker/features/trips_history/presentation/manager/trips_history_cubit/trips_history_cubit.dart';
import 'package:isnad_worker/features/trips_history/presentation/widgets/trips_counters_widget.dart';
import 'package:isnad_worker/features/trips_history/presentation/widgets/trips_history_widget.dart';

class TripsHistoryScreen extends StatefulWidget {
  const TripsHistoryScreen({super.key});

  @override
  State<TripsHistoryScreen> createState() => _TripsHistoryScreenState();
}

class _TripsHistoryScreenState extends State<TripsHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openTripsFilter(BuildContext context) async {
    final cubit = context.read<TripsHistoryCubit>();
    final filter = await TripsFilterSheetWidget.show(
      context,
      scope: HomeTripScope.history,
      initialFilter: cubit.tripsFilter,
    );
    if (filter != null) cubit.applyFilter(filter);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => TripsCountersCubit()..getCounters()),
        BlocProvider(create: (_) => TripsHistoryCubit()..getTrips()),
      ],
      child: BlocListener<TripUpdatesCubit, TripUpdatesState>(
        listener: (context, _) {
          context.read<TripsCountersCubit>().getCounters();
          context.read<TripsHistoryCubit>().getTrips();
        },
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
                  builder: (context) {
                    final cubit = context.read<TripsHistoryCubit>();
                    return BlocSelector<
                      TripsHistoryCubit,
                      TripsHistoryState,
                      bool
                    >(
                      selector: (_) => !cubit.tripsFilter.isEmpty,
                      builder: (context, isFilterActive) =>
                          CustomSearchFiledWithFilterWidget(
                            padding: EdgeInsets.only(bottom: 16.h),
                            controller: _searchController,
                            onChanged: cubit.search,
                            onAddTap: () => _openTripsFilter(context),
                            makefilter: isFilterActive,
                          ),
                    );
                  },
                ),
                Expanded(
                  child: TripsHistoryWidget(
                    searchController: _searchController,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
