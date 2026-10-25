import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_bottom_navigation_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_divider_widget.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:isnad_worker/features/profile/presentation/screens/edit_profile_screen/edit_profile_screen.dart';
import 'package:isnad_worker/features/profile/presentation/widgets/profile_info_item_widget.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'profile.profile'.tr()),
      bottomNavigationBar: AppBottomActionBar(
        child: CustomButton(
          title: 'profile.edit_profile'.tr(),
          onTap: () {
            AppNavigator.push(EditProfileScreen());
          },
        ),
      ),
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
              var profileModel = context.read<ProfileCubit>().userModel;

              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppContainer(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        24.verticalSpace,
                        ProfileInfoItemWidget(
                          icon: AppIcons.profileIcon,
                          title: 'profile.full_name'.tr(),
                          value: profileModel.fullName ?? '',
                        ),
                        16.verticalSpace,
                        CustomDivider(),
                        16.verticalSpace,

                        ProfileInfoItemWidget(
                          icon: AppIcons.profileIcon,
                          title: 'profile.user_name'.tr(),
                          value: profileModel.userName ?? '',
                        ),
                        16.verticalSpace,
                        CustomDivider(),
                        16.verticalSpace,

                        ProfileInfoItemWidget(
                          icon: AppIcons.profileCallIcon,

                          title: 'profile.phone'.tr(),
                          value: profileModel.mobileNumber ?? '',
                        ),
                        16.verticalSpace,

                        CustomDivider(),
                        16.verticalSpace,

                        ProfileInfoItemWidget(
                          icon: AppIcons.profileSmsProfileIcon,

                          title: 'profile.email'.tr(),
                          value: profileModel.email ?? '',
                        ),
                        16.verticalSpace,

                        CustomDivider(),

                        16.verticalSpace,
                        ProfileInfoItemWidget(
                          icon: AppIcons.profileNatIdIcon,
                          title: 'profile.national_id'.tr(),
                          value: profileModel.driverId ?? '',
                        ),
                        16.verticalSpace,

                        CustomDivider(),

                        16.verticalSpace,

                        ProfileInfoItemWidget(
                          icon: AppIcons.locationProfileIcon,
                          title: 'profile.branch'.tr(),
                          value: profileModel.branchName ?? '',
                        ),
                        // 16.verticalSpace,
                        // CustomDivider(),
                        // 16.verticalSpace,

                        // ProfileInfoItemWidget(
                        //   icon: AppIcons.vehicleModelIcon,
                        //   title: 'profile.driver_status'.tr(),
                        //   value: _translatedValue(
                        //     'driver_statuses',
                        //     profileModel.status,
                        //   ),
                        // ),
                        // 16.verticalSpace,
                        // CustomDivider(),
                        // 16.verticalSpace,

                        // ProfileInfoItemWidget(
                        //   icon: AppIcons.licencesIcon,
                        //   title: 'profile.license_number'.tr(),
                        //   value: profileModel.licenseNumber ?? '',
                        // ),
                        // 16.verticalSpace,
                        // CustomDivider(),
                        // 16.verticalSpace,

                        // ProfileInfoItemWidget(
                        //   icon: AppIcons.licencesIcon,
                        //   title: 'profile.license_status'.tr(),
                        //   value: _translatedValue(
                        //     'license_statuses',
                        //     profileModel.licenseStatus,
                        //   ),
                        // ),
                        // 16.verticalSpace,
                        // CustomDivider(),
                        // 16.verticalSpace,

                        // ProfileInfoItemWidget(
                        //   icon: AppIcons.profileCalendarIcon,
                        //   title: 'profile.license_expiry_date'.tr(),
                        //   value: profileModel.licenseExpiryDate ?? '',
                        // ),
                        // 16.verticalSpace,
                        // CustomDivider(),
                        // 16.verticalSpace,

                        // ProfileInfoItemWidget(
                        //   icon: AppIcons.profileCalendarIcon,
                        //   title: 'profile.shift'.tr(),
                        //   value: profileModel.shift?.name ?? '',
                        // ),
                        // 16.verticalSpace,
                        // CustomDivider(),

                        // 16.verticalSpace,

                        // ProfileInfoItemWidget(
                        //   icon: AppIcons.profileCalendarIcon,
                        //   title: 'profile.shift_time'.tr(),
                        //   value: _shiftTime(
                        //     profileModel.shift?.startTime,
                        //     profileModel.shift?.endTime,
                        //   ),
                        // ),
                        // 16.verticalSpace,
                        // CustomDivider(),
                        // 16.verticalSpace,

                        // ProfileInfoItemWidget(
                        //   icon: AppIcons.profileCalendarIcon,
                        //   title: 'profile.working_days'.tr(),
                        //   value: (profileModel.shift?.workingDays ?? [])
                        //       .map((day) => _translatedValue('days', day))
                        //       .join(', '),
                        //   valueMaxLines: 3,
                        // ),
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

  /// Translates a raw API value (e.g. `onTrip`) and falls back to the value
  /// itself when no translation exists yet.
  String _translatedValue(String group, String? value) {
    if (value == null) return '';
    final key = 'profile.$group.$value';
    return key.trExists() ? key.tr() : value;
  }

  /// `08:00:00` + `16:00:00` → `08:00 - 16:00`.
  String _shiftTime(String? start, String? end) {
    if (start == null || end == null) return '';
    String hhmm(String time) => time.length >= 5 ? time.substring(0, 5) : time;
    return '${hhmm(start)} - ${hhmm(end)}';
  }
}
