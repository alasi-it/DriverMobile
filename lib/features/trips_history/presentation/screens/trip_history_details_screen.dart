import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_request_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_stop_status_enum.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/status_badge_widget.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_location_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';
import 'package:isnad_worker/features/trips/presentation/manager/trip_details_cubit/trip_details_cubit.dart';
import 'package:isnad_worker/features/trips_history/presentation/widgets/request_history_card_widget.dart';
import 'package:isnad_worker/features/trips_history/presentation/widgets/trip_summary_card_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TripHistoryDetailsScreen extends StatelessWidget {
  const TripHistoryDetailsScreen({super.key, required this.tripId});
  final String tripId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TripDetailsCubit()..getTripDetails(tripId),
      child: BlocBuilder<TripDetailsCubit, TripDetailsState>(
        builder: (context, state) {
          final cubit = context.read<TripDetailsCubit>();
          final trip = cubit.tripDetailsModel;

          return Scaffold(
            appBar: CustomAppBar(
              centerTitle: false,
              actions: [
                if (trip != null)
                  StatusBadgeWidget(
                    color: trip.status.color,
                    labelKey: trip.status.labelKey,
                  ),
              ],
              titleWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'trips.details.screen_title'.tr(),
                    style: AppTextStyles.font12Regular,
                  ),
                  if (trip != null)
                    Text(trip.tripNumber, style: AppTextStyles.font16Bold),
                ],
              ),
            ),
            body: _buildBody(cubit, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(TripDetailsCubit cubit, TripDetailsState state) {
    if (state is TripDetailsLoading) {
      return Skeletonizer(
        ignorePointers: true,
        child: _TripHistoryDetailsBody(trip: _skeletonTrip),
      );
    } else if (state is TripDetailsError) {
      return Center(
        child: ErrorWidgetWithMsg(
          msg: state.message,
          onRetry: () => cubit.getTripDetails(tripId),
        ),
      );
    }
    return _TripHistoryDetailsBody(trip: cubit.tripDetailsModel!);
  }

  static final TripDetailsModel _skeletonTrip = TripDetailsModel(
    id: '',
    tripNumber: 'TRIP-0000-000000',
    status: HomeTripStatus.completed,
    tripType: HomeTripType.singleDrop,
    scheduledStart: DateTime(2026),
    actualStartAt: DateTime(2026),
    completedAt: DateTime(2026),
    stops: List.generate(
      2,
      (index) => TripStopModel(
        sequence: index + 1,
        transportationRequestId: '$index',
        requestNumber: 'REQ-0000-000000',
        requestType: TripRequestType.workerTransport,
        status: TripStopStatus.delivered,
        pickup: const TripStopLocationModel(
          locationName: 'Loading pickup location',
          address: 'Loading pickup address',
          contactName: 'Loading contact name',
          contactNumber: '+966 00 000 0000',
        ),
        destination: const TripStopLocationModel(
          locationName: 'Loading destination',
          address: 'Loading destination address',
          contactName: 'Loading contact name',
          contactNumber: '+966 00 000 0000',
        ),
      ),
    ),
  );
}

class _TripHistoryDetailsBody extends StatelessWidget {
  const _TripHistoryDetailsBody({required this.trip});

  final TripDetailsModel trip;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppPadding.symmetric(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.h,
        children: [
          TripSummaryCardWidget(trip: trip),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'trips_history.card.requests_progress'.tr(),
                style: AppTextStyles.font12Regular,
              ),
              Text(
                '${trip.deliveredCount}/${trip.requestCount} ${'trips_history.card.completed'.tr()}',
                style: AppTextStyles.font12Regular.copyWith(
                  color: AppColors.successForeground,
                ),
              ),
            ],
          ),
          for (final stop in trip.stops)
            RequestHistoryCardWidget(
              stop: stop,
              cancellationRequest: trip.cancellationRequestFor(
                stop.transportationRequestId,
              ),
            ),
        ],
      ),
    );
  }
}
