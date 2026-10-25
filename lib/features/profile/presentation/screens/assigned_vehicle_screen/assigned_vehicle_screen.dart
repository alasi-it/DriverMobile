import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/utils/enums/vehicle_category_enum.dart';
import 'package:isnad_worker/core/utils/helper/date_time_helper.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_divider_widget.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/profile/data/model/profile_model/vehicle.dart';
import 'package:isnad_worker/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:isnad_worker/features/profile/presentation/widgets/profile_info_item_widget.dart';

class AssignedVehicleScreen extends StatelessWidget {
  const AssignedVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'profile.assigned_vehicle'.tr()),
      // bottomNavigationBar: AppBottomActionBar(
      //   child: CustomButton(title: 'profile.edit_profile'.tr(), onTap: () {}),
      // ),
      body: SingleChildScrollView(
        padding: AppPadding.symmetric(),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is GetProfileLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is GetProfileErrorState) {
              return ErrorWidgetWithMsg(
                msg: state.errorMessage,
                onRetry: () => context.read<ProfileCubit>().getProfile(),
              );
            } else {
              var vehicle = context.read<ProfileCubit>().userModel.vehicle;

              // Rows without a value from the API are hidden.
              final items = [
                ProfileInfoItemWidget(
                  icon: AppIcons.plateIcon,
                  title: 'profile.plate_number'.tr(),
                  value: vehicle?.plateNumber ?? '',
                ),
                ProfileInfoItemWidget(
                  icon: AppIcons.vehicleModelIcon,
                  title: 'profile.brand_model'.tr(),
                  value: _brandModel(vehicle),
                ),
                ProfileInfoItemWidget(
                  icon: AppIcons.profileCalendarIcon,
                  title: 'profile.model_year'.tr(),
                  value: vehicle?.modelYear?.toString() ?? '',
                ),
                ProfileInfoItemWidget(
                  icon: AppIcons.vehicleTypeIcon,
                  title: 'profile.vehicle_type'.tr(),
                  value: vehicle?.category?.labelKey.tr() ?? '',
                ),
                ProfileInfoItemWidget(
                  icon: AppIcons.vehicleColorIcon,
                  title: 'profile.vehicle_color'.tr(),
                  value: vehicle?.color ?? '',
                ),
                ProfileInfoItemWidget(
                  icon: AppIcons.vehicleCapacityIcon,
                  title: 'profile.vehicle_capacity'.tr(),
                  value: _seats(vehicle?.seatingCapacity),
                ),
                ProfileInfoItemWidget(
                  icon: AppIcons.vehicleStatusIcon,
                  title: 'profile.vehicle_status'.tr(),
                  value: _translatedValue('vehicle_statuses', vehicle?.status),
                ),
                ProfileInfoItemWidget(
                  icon: AppIcons.calendarTickIcon,
                  title: 'profile.assigned_since'.tr(),
                  value: vehicle?.assignedSince == null
                      ? ''
                      : DateTimeHelper.formatDate(
                          vehicle?.assignedSince,
                          context.locale.languageCode,
                        ),
                ),
              ].where((item) => item.value.trim().isNotEmpty).toList();

              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppContainer(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        24.verticalSpace,
                        for (var i = 0; i < items.length; i++) ...[
                          if (i > 0) ...[
                            16.verticalSpace,
                            CustomDivider(),
                            16.verticalSpace,
                          ],
                          items[i],
                        ],
                        24.verticalSpace,
                      ],
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  /// `Toyota` + `Hiace` → `Toyota - Hiace`.
  String _brandModel(Vehicle? vehicle) => [vehicle?.make, vehicle?.model]
      .whereType<String>()
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .join(' - ');

  String _seats(int? count) => count == null
      ? ''
      : 'trips.details.seats_count'.tr(namedArgs: {'count': '$count'});

  /// Translates a raw API value (e.g. `maintenance`) and falls back to the
  /// value itself when no translation exists yet.
  String _translatedValue(String group, String? value) {
    if (value == null) return '';
    final key = 'profile.$group.$value';
    return key.trExists() ? key.tr() : value;
  }
}
