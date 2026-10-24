import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_request_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_stop_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/vehicle_category_enum.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_bottom_navigation_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/status_badge_widget.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_vehicle_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_location_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';
import 'package:isnad_worker/features/trips/manager/trip_details_cubit/trip_details_cubit.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/delivery_confirmation_sheet_widget.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/transfer_request_card_widget.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/trip_schedule_summary_card.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TripDetailsScreen extends StatelessWidget {
  const TripDetailsScreen({super.key, required this.tripId});
  final String tripId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TripDetailsCubit(tripId: tripId)..getTripDetails(),
      child: BlocBuilder<TripDetailsCubit, TripDetailsState>(
        builder: (context, state) {
          final trip = state is TripDetailsLoaded ? state.trip : null;

          return Scaffold(
            bottomNavigationBar: trip != null && trip.canStart
                ? AppBottomActionBar(
                    child: CustomButton(
                      title: 'trips.details.start_trip_button'.tr(),
                      icon: AppIcons.startActionIcon,
                    ),
                  )
                : null,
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
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, TripDetailsState state) {
    if (state is TripDetailsLoaded) {
      return _TripDetailsBody(trip: state.trip);
    } else if (state is TripDetailsError) {
      return Center(
        child: ErrorWidgetWithMsg(
          msg: state.message,
          onRetry: context.read<TripDetailsCubit>().getTripDetails,
        ),
      );
    }
    return Skeletonizer(
      ignorePointers: true,
      child: _TripDetailsBody(trip: _skeletonTrip),
    );
  }

  /// Placeholder trip rendered under [Skeletonizer] while the details load.
  static final TripDetailsModel _skeletonTrip = TripDetailsModel(
    id: '',
    tripNumber: 'TRIP-0000-000000',
    status: HomeTripStatus.assigned,
    tripType: HomeTripType.singleDrop,
    scheduledStart: DateTime(2026),
    stops: List.generate(
      2,
      (index) => TripStopModel(
        sequence: index + 1,
        transportationRequestId: '$index',
        requestNumber: 'REQ-0000-000000',
        requestType: TripRequestType.workerTransport,
        status: TripStopStatus.pending,
        pickup: const TripStopLocationModel(
          locationName: 'Loading pickup location',
          contactName: 'Loading contact',
          contactNumber: '+966 00 000 0000',
        ),
        destination: const TripStopLocationModel(
          locationName: 'Loading destination',
          contactName: 'Loading contact',
          contactNumber: '+966 00 000 0000',
        ),
      ),
    ),
  );
}

class _TripDetailsBody extends StatelessWidget {
  const _TripDetailsBody({required this.trip});

  final TripDetailsModel trip;

  String _vehicleLabel(HomeTripVehicleModel? vehicle) {
    if (vehicle == null) return '-';
    final category = vehicle.category.labelKey.tr();
    final seats = vehicle.seatingCapacity;
    if (seats == null) return category;
    return '$category - ${'trips.details.seats_count'.tr(namedArgs: {'count': '$seats'})}';
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.languageCode;
    final scheduledStart = trip.scheduledStart;
    final passengers =
        '${trip.knownPassengerTotal}${trip.hasUnknownPassengerCount ? '+' : ''}';

    return SingleChildScrollView(
      padding: AppPadding.symmetric(),
      child: Column(
        spacing: 16.h,
        children: [
          TripScheduleSummaryCard(
            scheduledDateLabel: scheduledStart == null
                ? '-'
                : DateFormat('dd MMMM, yyyy', locale).format(scheduledStart),
            scheduledTimeLabel: scheduledStart == null
                ? '-'
                : DateFormat('hh:mm a', locale).format(scheduledStart),
            assignedVehicleLabel: _vehicleLabel(trip.vehicle),
            totalPassengersLabel: 'trips.passengers_count'.tr(
              namedArgs: {'count': passengers},
            ),
            cancelledCount: trip.cancelledStopCount,
            confirmedCount: trip.deliveredCount,
            transferRequestsCount: trip.requestCount,
          ),
          for (final stop in trip.stops)
            TransferRequestCardWidget(
              stop: stop,
              onConfirm: () => DeliveryConfirmationSheetWidget.show(
                context,
                orderId: stop.requestNumber,
              ),
            ),
        ],
      ),
    );
  }
}
