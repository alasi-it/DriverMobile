import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';
import 'package:isnad_worker/core/utils/widgets/status/custom_empty.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/features/home/domain/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/features/home/manager/home_trips_cubit/home_trips_cubit.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_trips_list_view.dart';
import 'package:isnad_worker/features/trips/presentation/screens/trip_details_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Loads the driver's trips and renders the loading, error, empty and
/// paginated list states.
class HomeTripsWidget extends StatelessWidget {
  const HomeTripsWidget({super.key});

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
    return BlocProvider(
      create: (_) => HomeTripsCubit()..getTrips(),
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
            return SingleChildScrollView(
              child: CustomEmpty(
                image: AppImages.noTrip,
                text: 'home.no_trips'.tr(),
              ),
            );
          }
          return HomeTripsListView(
            trips: cubit.trips,
            isLoadingMore: cubit.isLoadingMore,
            onLoadMore: cubit.loadMore,
            onTripTap: (_) => AppNavigator.push(const TripDetailsScreen()),
          );
        },
      ),
    );
  }
}
