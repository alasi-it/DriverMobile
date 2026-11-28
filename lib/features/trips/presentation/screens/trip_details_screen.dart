import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_request_type_enum.dart';
import 'package:isnad_worker/core/utils/enums/trip_stop_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/vehicle_category_enum.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';
import 'package:isnad_worker/core/utils/helper/date_time_helper.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_bottom_navigation_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/status_badge_widget.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/home/data/models/home_trip_model/home_trip_vehicle_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_details_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_location_model.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';
import 'package:isnad_worker/features/trips/presentation/manager/trip_details_cubit/trip_details_cubit.dart';
import 'package:isnad_worker/features/trips/presentation/manager/trip_updates_cubit/trip_updates_cubit.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/canceled_sheet_widget.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/delivery_confirmation_sheet_widget.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/transfer_request_card_widget.dart';
import 'package:isnad_worker/features/trips/presentation/widgets/trip_schedule_summary_card.dart';
import 'package:isnad_worker/features/trips_history/presentation/screens/trip_history_details_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TripDetailsScreen extends StatelessWidget {
  const TripDetailsScreen({super.key, required this.tripId});
  final String tripId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TripDetailsCubit()..getTripDetails(tripId),
      child: BlocConsumer<TripDetailsCubit, TripDetailsState>(
        listener: (context, state) {
          if (state is TripDetailsLoaded &&
              HomeTripScope.history.statuses.contains(state.trip.status)) {
            AppNavigator.replace(TripHistoryDetailsScreen(tripId: tripId));
          }
          if (state is StartTripError) {
            AppToast.error(state.message);
          }
          if (state is StartTripSuccess) {
            AppToast.success('trips.details.trip_started_successfully'.tr());
            context.read<TripUpdatesCubit>().tripUpdated(tripId);
          }
        },
        builder: (context, state) {
          final cubit = context.read<TripDetailsCubit>();
          final trip = cubit.tripDetailsModel;

          return Scaffold(
            bottomNavigationBar: trip == null
                ? null
                : _buildBottomBar(context, cubit, state, trip),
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

  /// Start and cancel-trip actions; null when neither is available.
  Widget? _buildBottomBar(
    BuildContext context,
    TripDetailsCubit cubit,
    TripDetailsState state,
    TripDetailsModel trip,
  ) {
    final showStart = trip.canStart && trip.hasActiveStops;
    final showCancel = trip.canCancelTrip;
    if (!showStart && !showCancel) return null;

    final starting = state is StartTripLoading;

    return AppBottomActionBar(
      child: Row(
        spacing: 16.w,
        children: [
          if (showStart)
            Expanded(
              child: CustomButton(
                title: 'trips.details.start_trip_button'.tr(),
                icon: AppIcons.startActionIcon,
                loading: starting,
                onTap: () => cubit.startTrip(tripId),
              ),
            ),
          if (showCancel)
            Expanded(
              child: CustomButton(
                title: 'trips.details.cancel_trip_button'.tr(),
                icon: AppIcons.cancelIcon,
                bgColor: Colors.transparent,
                textColor: AppColors.errorColor,
                borderColor: AppColors.errorColor,
                onTap: starting ? null : () => _cancelTrip(context, trip),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _cancelTrip(BuildContext context, TripDetailsModel trip) async {
    final requested = await CanceledSheetWidget.showForTrip(
      context,
      tripId: tripId,
      tripNumber: trip.tripNumber,
    );
    if (requested == true && context.mounted) {
      context.read<TripDetailsCubit>().getTripDetails(tripId);
      context.read<TripUpdatesCubit>().tripUpdated(tripId);
    }
  }

  Widget _buildBody(TripDetailsCubit cubit, TripDetailsState state) {
    if (state is TripDetailsLoading) {
      return Skeletonizer(
        ignorePointers: true,
        child: _TripDetailsBody(trip: _skeletonTrip),
      );
    } else if (state is TripDetailsError) {
      return Center(
        child: ErrorWidgetWithMsg(
          msg: state.message,
          onRetry: () => cubit.getTripDetails(tripId),
        ),
      );
    }
    return _TripDetailsBody(trip: cubit.tripDetailsModel!);
  }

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
            scheduledDateLabel: DateTimeHelper.formatDate(
              scheduledStart,
              locale,
            ),
            scheduledTimeLabel: DateTimeHelper.formatTime(
              scheduledStart,
              locale,
            ),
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
              onConfirm: () async {
                final delivered = await DeliveryConfirmationSheetWidget.show(
                  context,
                  tripId: trip.id,
                  stop: stop,
                );
                if (delivered && context.mounted) {
                  context.read<TripDetailsCubit>().getTripDetails(trip.id);
                  context.read<TripUpdatesCubit>().tripUpdated(trip.id);
                }
              },
              // A trip cancellable as a whole is cancelled from the bottom
              // bar, so its stop doesn't offer a second cancel button.
              onCancel: trip.canCancelTrip
                  ? null
                  : () async {
                      final cancelled = await CanceledSheetWidget.show(
                        context,
                        tripId: trip.id,
                        stop: stop,
                      );
                      if (cancelled == true && context.mounted) {
                        context.read<TripDetailsCubit>().getTripDetails(
                          trip.id,
                        );
                        context.read<TripUpdatesCubit>().tripUpdated(trip.id);
                      }
                    },
            ),
        ],
      ),
    );
  }
}
