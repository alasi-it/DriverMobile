import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/utils/dialogs/show_app_bottom_sheet.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_status_enum.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_type_enum.dart';
import 'package:isnad_worker/core/utils/models/trips_filter_model.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/filters/filter_sheet_header_widget.dart';
import 'package:isnad_worker/core/utils/widgets/filters/single_choice_filter_widget.dart';

/// Filters the trips list by trip type and by the statuses of [scope].
class TripsFilterSheetWidget extends StatefulWidget {
  const TripsFilterSheetWidget({
    super.key,
    required this.scope,
    required this.initialFilter,
  });

  final HomeTripScope scope;
  final TripsFilterModel initialFilter;

  /// Resolves to the applied filter, or `null` when the sheet is dismissed.
  static Future<TripsFilterModel?> show(
    BuildContext context, {
    required HomeTripScope scope,
    required TripsFilterModel initialFilter,
  }) {
    return showAppBottomSheet<TripsFilterModel>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) =>
          TripsFilterSheetWidget(scope: scope, initialFilter: initialFilter),
    );
  }

  @override
  State<TripsFilterSheetWidget> createState() => _TripsFilterSheetWidgetState();
}

class _TripsFilterSheetWidgetState extends State<TripsFilterSheetWidget> {
  late HomeTripType? _tripType = widget.initialFilter.tripType;
  late HomeTripStatus? _status = widget.initialFilter.status;

  /// Bumped on reset so the choice widgets drop their own selection.
  int _resetKey = 0;

  void _reset() {
    setState(() {
      _tripType = null;
      _status = null;
      _resetKey++;
    });
  }

  void _apply() {
    Navigator.pop(
      context,
      TripsFilterModel(status: _status, tripType: _tripType),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FilterSheetHeader(title: 'filter.title'.tr()),
            SizedBox(height: 24.h),
            SingleChoiceFilterWidget<HomeTripType>(
              key: ValueKey('trip_type_$_resetKey'),
              title: 'filter.trip_type'.tr(),
              options: const [HomeTripType.multiDrop, HomeTripType.singleDrop],
              labelBuilder: (type) => type.labelKey.tr(),
              initialSelected: _tripType,
              onChanged: (type) => _tripType = type,
            ),
            SizedBox(height: 24.h),
            SingleChoiceFilterWidget<HomeTripStatus>(
              key: ValueKey('status_$_resetKey'),
              title: 'filter.status'.tr(),
              options: widget.scope.statuses,
              labelBuilder: (status) => status.labelKey.tr(),
              initialSelected: _status,
              onChanged: (status) => _status = status,
            ),
            SizedBox(height: 32.h),
            Row(
              spacing: 16.w,
              children: [
                Expanded(
                  child: CustomButton(
                    title: 'filter.apply'.tr(),
                    onTap: _apply,
                    borderRadius: BorderRadius.circular(8.r),
                    borderColor: AppColors.primary,
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    title: 'filter.reset'.tr(),
                    onTap: _reset,
                    bgColor: Theme.of(context).colorScheme.surface,
                    textColor: AppColors.primary,
                    borderColor: AppColors.primary,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
