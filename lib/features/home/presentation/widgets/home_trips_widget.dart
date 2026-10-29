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
import 'package:isnad_worker/features/home/presentation/manager/home_trips_cubit/home_trips_cubit.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_trips_list_view.dart';
import 'package:isnad_worker/features/notification/presentation/manager/unread_notifications_count_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Loads the driver's trips and renders the loading, error, empty and
/// paginated list states.
class HomeTripsWidget extends StatelessWidget {
  const HomeTripsWidget({super.key, required this.searchController});

  final TextEditingController searchController;

  /// Placeholder cards rendered under [Skeletonizer] while trips load.
  static final List<HomeTripModel> _skeletonTrips = List.generate(
    2,
    (index) => HomeTripModel(
      id: '$index',
      tripNumber: 'TRIP-0000-000000',
      status: HomeTripStatus.assigned,
      tripType: HomeTripType.singleDrop,
      scheduledStart: DateTime(2026),
      notes: 'Loading trip notes',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () {
        final cubit = context.read<HomeTripsCubit>();
        searchController.clear();
        cubit.clearSearch();
        return Future.wait([
          cubit.getTrips(forceRefresh: true),
          context.read<UnreadNotificationsCountCubit>().fetchUnreadCount(),
        ]);
      },
      child: BlocConsumer<HomeTripsCubit, HomeTripsState>(
        listener: (context, state) {
          if (state is HomeTripsLoadMoreError) {
            AppToast.error(state.message);
          }
        },
        builder: (context, state) {
          final cubit = context.read<HomeTripsCubit>();
          if (state is HomeTripsLoading) {
            return Skeletonizer(
              ignorePointers: true,
              child: HomeTripsListView(trips: _skeletonTrips),
            );
          } else if (state is HomeTripsError) {
            return ErrorWidgetWithMsg(
              msg: state.message,
              onRetry: () => cubit.getTrips(forceRefresh: true),
            );
          } else if (cubit.trips.isEmpty) {
            return CustomEmpty(
              scrollable: true,
              image: AppImages.noTrip,
              text: cubit.filter.isEmpty && cubit.tripsFilter.isEmpty
                  ? 'home.no_trips'.tr()
                  : 'home.no_search_results'.tr(),
            );
          }
          return HomeTripsListView(
            trips: cubit.trips,
            physics: const AlwaysScrollableScrollPhysics(),
            isLoadingMore: cubit.isLoadingMore,
            onLoadMore: cubit.loadMore,
          );
        },
      ),
    );
  }
}
