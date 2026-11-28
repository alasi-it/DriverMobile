import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/cancellation_scope_enum.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/fields/custom_field_dropdown.dart';
import 'package:isnad_worker/core/utils/widgets/fields/custom_field_text.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/trips/data/models/trip_details_model/trip_stop_model.dart';
import 'package:isnad_worker/features/trips/presentation/manager/trip_cancellation_cubit/trip_cancellation_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CanceledSheetWidget extends StatelessWidget {
  const CanceledSheetWidget({
    super.key,
    required this.tripId,
    required this.scope,
    required this.subtitle,
    this.transportationRequestId,
  });

  final String tripId;
  final CancellationScope scope;

  /// Shown under the title: the request number for a stop, the trip number
  /// for a whole trip.
  final String subtitle;

  /// The stop being cancelled; null when [scope] is [CancellationScope.trip].
  final String? transportationRequestId;

  /// Cancels a single stop of the trip. Resolves to `true` once the
  /// cancellation request was sent.
  static Future<bool?> show(
    BuildContext context, {
    required String tripId,
    required TripStopModel stop,
  }) {
    return _show(
      context,
      CanceledSheetWidget(
        tripId: tripId,
        scope: CancellationScope.transportationRequest,
        subtitle: stop.requestNumber,
        transportationRequestId: stop.transportationRequestId,
      ),
    );
  }

  /// Cancels the whole trip. Resolves to `true` once the cancellation request
  /// was sent.
  static Future<bool?> showForTrip(
    BuildContext context, {
    required String tripId,
    required String tripNumber,
  }) {
    return _show(
      context,
      CanceledSheetWidget(
        tripId: tripId,
        scope: CancellationScope.trip,
        subtitle: tripNumber,
      ),
    );
  }

  static Future<bool?> _show(BuildContext context, CanceledSheetWidget sheet) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => sheet,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TripCancellationCubit()..getCancellationReasons(scope),
      child: _CanceledSheetWidgetView(
        tripId: tripId,
        scope: scope,
        subtitle: subtitle,
        transportationRequestId: transportationRequestId,
      ),
    );
  }
}

class _CanceledSheetWidgetView extends StatefulWidget {
  const _CanceledSheetWidgetView({
    required this.tripId,
    required this.scope,
    required this.subtitle,
    this.transportationRequestId,
  });

  final String tripId;
  final CancellationScope scope;
  final String subtitle;
  final String? transportationRequestId;

  @override
  State<_CanceledSheetWidgetView> createState() =>
      _CanceledSheetWidgetViewState();
}

class _CanceledSheetWidgetViewState extends State<_CanceledSheetWidgetView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _notesController = TextEditingController();
  String? _selectedReasonId;

  bool get _isTrip => widget.scope == CancellationScope.trip;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate() || _selectedReasonId == null) {
      return;
    }
    final notes = _notesController.text.trim();
    context.read<TripCancellationCubit>().requestCancellation(
      tripId: widget.tripId,
      scope: widget.scope,
      transportationRequestId: widget.transportationRequestId,
      cancellationReasonId: _selectedReasonId!,
      notes: notes.isEmpty ? null : notes,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TripCancellationCubit, TripCancellationState>(
      listener: (context, state) {
        if (state is RequestCancellationError) {
          AppToast.error(state.message);
        }
        if (state is RequestCancellationSuccess) {
          AppToast.success('trips.cancel_sheet.success'.tr());
          Navigator.pop(context, true);
        }
      },
      builder: (context, state) {
        final cubit = context.read<TripCancellationCubit>();

        return SafeArea(
          child: AppContainer(
            padding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              top: 16.h,
              bottom: 16.h + MediaQuery.of(context).viewInsets.bottom,
            ),
            boxShadow: [AppDimensions.sheetShadow],
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16.h,
                  children: [
                    Row(
                      spacing: 12.w,
                      children: [
                        AppContainer(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(8.r),
                          shape: BoxShape.circle,
                          color: AppColors.errorSurface,
                          child: SvgPicture.asset(AppIcons.cancelIcon),
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (_isTrip
                                      ? 'trips.cancel_sheet.trip_title'
                                      : 'trips.cancel_sheet.title')
                                  .tr(),
                              style: AppTextStyles.font12Medium.copyWith(
                                color: AppColors.typographySubtitle,
                              ),
                            ),
                            Text(
                              widget.subtitle,
                              style: AppTextStyles.font16Bold.copyWith(
                                color: AppColors.typographyHeading,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    _buildReasons(cubit, state),

                    CustomFieldText(
                      title: 'trips.cancel_sheet.notes_title'.tr(),
                      controller: _notesController,
                      minLines: 2,
                      hintText: 'trips.cancel_sheet.notes_hint'.tr(),
                    ),
                    CustomButton(
                      title:
                          (_isTrip
                                  ? 'trips.cancel_sheet.trip_confirm_button'
                                  : 'trips.cancel_sheet.confirm_button')
                              .tr(),
                      bgColor: AppColors.errorColor,
                      loading: state is RequestCancellationLoading,
                      onTap: _submit,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildReasons(
    TripCancellationCubit cubit,
    TripCancellationState state,
  ) {
    if (state is CancellationReasonsLoading) {
      return Skeletonizer(ignorePointers: true, child: _reasonsDropdown([]));
    } else if (state is CancellationReasonsError) {
      return ErrorWidgetWithMsg(
        msg: state.message,
        onRetry: () => cubit.getCancellationReasons(widget.scope),
      );
    }
    return _reasonsDropdown(
      cubit.reasons
          .map(
            (reason) => DropdownItem(id: reason.id, label: reason.reasonName),
          )
          .toList(),
      enabled: state is! RequestCancellationLoading,
    );
  }

  Widget _reasonsDropdown(
    List<DropdownItem<String>> items, {
    bool enabled = true,
  }) {
    return CustomFieldDropdown<String>(
      showInBottomSheet: true,
      title: 'trips.cancel_sheet.reason_title'.tr(),
      titleStyle: AppTextStyles.font16Medium,
      hintText: 'trips.cancel_sheet.reason_hint'.tr(),
      items: items,
      enabled: enabled,
      selected: _selectedReasonId,
      onChanged: (id) => setState(() => _selectedReasonId = id),
    );
  }
}
