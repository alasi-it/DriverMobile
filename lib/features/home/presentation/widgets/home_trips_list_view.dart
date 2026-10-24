import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_model.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_trip_card_widget.dart';
import 'package:isnad_worker/features/trips/presentation/screens/trip_details_screen.dart';

/// Displays a set of [HomeTripModel]s as a separated, scrollable list.
/// Purely presentational — pass whatever data source (mock, cubit state, API) via [trips].
/// Calls [onLoadMore] when the user scrolls near the end of the list.
class HomeTripsListView extends StatelessWidget {
  const HomeTripsListView({
    super.key,
    required this.trips,
    this.onLoadMore,
    this.isLoadingMore = false,
    this.padding,
    this.physics,
    this.shrinkWrap = false,
  });

  final List<HomeTripModel> trips;
  final VoidCallback? onLoadMore;
  final bool isLoadingMore;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;

  bool _onScroll(ScrollUpdateNotification notification) {
    if (onLoadMore != null &&
        notification.depth == 0 &&
        (notification.scrollDelta ?? 0) > 0 &&
        notification.metrics.extentAfter < 300.h) {
      onLoadMore!();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = trips.length + (isLoadingMore ? 1 : 0);

    return NotificationListener<ScrollUpdateNotification>(
      onNotification: _onScroll,
      child: ListView.separated(
        padding:
            padding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        physics: physics,
        shrinkWrap: shrinkWrap,
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(height: 16.h),
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.only(bottom: index == itemCount - 1 ? 120.h : 0),
          child: index == trips.length
              ? Center(
                  child: SizedBox(
                    width: 26.w,
                    height: 26.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 3.w,
                      color: AppColors.primary,
                    ),
                  ),
                )
              : HomeTripCardWidget(
                  trip: trips[index],
                  onTap: () {
                    AppNavigator.push(
                      TripDetailsScreen(tripId: trips[index].id),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
