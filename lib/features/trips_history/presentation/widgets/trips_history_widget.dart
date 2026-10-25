import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';
import 'package:isnad_worker/core/utils/widgets/status/custom_empty.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/trips_history/presentation/manager/trips_counters_cubit/trips_counters_cubit.dart';
import 'package:isnad_worker/features/trips_history/presentation/manager/trips_history_cubit/trips_history_cubit.dart';
import 'package:isnad_worker/features/trips_history/presentation/widgets/trips_history_list_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TripsHistoryWidget extends StatelessWidget {
  const TripsHistoryWidget({super.key, required this.searchController});

  final TextEditingController searchController;

  static final List<HomeTripModel> _skeletonTrips = List.generate(
    2,
    (index) => HomeTripModel(
      id: '$index',
      tripNumber: 'TRIP-0000-000000',
      status: HomeTripStatus.completed,
      tripType: HomeTripType.singleDrop,
      scheduledStart: DateTime(2026),
    ),
  );

  Future<void> _refresh(BuildContext context) => Future.wait([
    context.read<TripsCountersCubit>().getCounters(),
    context.read<TripsHistoryCubit>().getTrips(),
  ]);

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () {
        searchController.clear();
        context.read<TripsHistoryCubit>().clearSearch();
        return _refresh(context);
      },
      child: BlocConsumer<TripsHistoryCubit, TripsHistoryState>(
        listener: (context, state) {
          if (state is TripsHistoryLoadMoreError) {
            AppToast.error(state.message);
          }
        },
        builder: (context, state) {
          final cubit = context.read<TripsHistoryCubit>();
          if (state is TripsHistoryLoading) {
            return Skeletonizer(
              ignorePointers: true,
              child: TripsHistoryListView(trips: _skeletonTrips),
            );
          } else if (state is TripsHistoryError) {
            return SingleChildScrollView(
              child: ErrorWidgetWithMsg(
                msg: state.message,
                onRetry: () => _refresh(context),
              ),
            );
          } else if (cubit.trips.isEmpty) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: CustomEmpty(
                image: AppImages.noTrip,
                text: cubit.filter.isEmpty
                    ? 'trips_history.no_trips'.tr()
                    : 'trips_history.no_search_results'.tr(),
              ),
            );
          }
          return TripsHistoryListView(
            trips: cubit.trips,
            isLoadingMore: cubit.isLoadingMore,
            onLoadMore: cubit.loadMore,
          );
        },
      ),
    );
  }
}
