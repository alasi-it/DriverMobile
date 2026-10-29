import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/home_trip_scope_enum.dart';
import 'package:isnad_worker/core/utils/widgets/filters/trips_filter_sheet_widget.dart';
import 'package:isnad_worker/core/utils/widgets/images/cached_image_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/features/home/presentation/manager/home_trips_cubit/home_trips_cubit.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_search_filed_widget.dart';
import 'package:isnad_worker/features/notification/presentation/manager/unread_notifications_count_cubit.dart';
import 'package:isnad_worker/features/notification/presentation/screens/notification_screen.dart';
import 'package:isnad_worker/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeTopBarWidget extends StatelessWidget {
  const HomeTopBarWidget({super.key, required this.searchController});

  final TextEditingController searchController;

  Future<void> _openTripsFilter(BuildContext context) async {
    final cubit = context.read<HomeTripsCubit>();
    final filter = await TripsFilterSheetWidget.show(
      context,
      scope: HomeTripScope.active,
      initialFilter: cubit.tripsFilter,
    );
    if (filter != null) cubit.applyFilter(filter);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.appBarGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                spacing: 6.w,
                children: const [
                  Expanded(child: _ProfileGreetingWidget()),
                  _NotificationBellWidget(),
                ],
              ),
              SizedBox(height: 16.h),
              BlocSelector<HomeTripsCubit, HomeTripsState, bool>(
                selector: (_) =>
                    !context.read<HomeTripsCubit>().tripsFilter.isEmpty,
                builder: (context, isFilterActive) => HomeSearchFiledWidget(
                  controller: searchController,
                  onChanged: context.read<HomeTripsCubit>().search,
                  onFilterTap: () => _openTripsFilter(context),
                  isFilterActive: isFilterActive,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Avatar and greeting of the logged-in driver.
class _ProfileGreetingWidget extends StatelessWidget {
  const _ProfileGreetingWidget();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final cubit = context.read<ProfileCubit>();
        if (state is GetProfileErrorState) {
          return _ProfileErrorWidget(onRetry: cubit.getProfile);
        }
        final model = cubit.userModel;
        return Skeletonizer(
          enabled: state is GetProfileLoadingState,
          ignorePointers: true,
          child: _GreetingWidget(
            fullName: model.fullName ?? '',
            imageUrl: model.imageUrl,
            photoFileId: model.profilePhotoFileId,
          ),
        );
      },
    );
  }
}

class _GreetingWidget extends StatelessWidget {
  const _GreetingWidget({
    required this.fullName,
    this.imageUrl,
    this.photoFileId,
  });

  final String fullName;
  final String? imageUrl;
  final String? photoFileId;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6.w,
      children: [
        ClipOval(
          child: CachedImageWidget(
            imageUrl: imageUrl,
            cacheKey: photoFileId,
            fallbackAsset: AppImages.defaultImage,
            width: 48.w,
            height: 48.w,
            fit: BoxFit.cover,
          ),
        ),
        Expanded(
          child: Column(
            spacing: 8.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fullName.isEmpty
                    ? 'home.welcome'.tr()
                    : 'home.welcome_with_name'.tr(
                        namedArgs: {'name': fullName},
                      ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.font18Bold.copyWith(
                  color: AppColors.white,
                  height: 1.4,
                  letterSpacing: 0,
                ),
              ),
              Text(
                'home.how_can_help'.tr(),
                style: AppTextStyles.font13Regular.copyWith(
                  color: AppColors.white,
                  height: 1.4,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Compact inline error: the shared error widget's illustration doesn't fit
/// in the top bar.
class _ProfileErrorWidget extends StatelessWidget {
  const _ProfileErrorWidget({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        Text(
          'home.profile_error'.tr(),
          style: AppTextStyles.font13Regular.copyWith(color: AppColors.white),
        ),
        GestureDetector(
          onTap: onRetry,
          child: Text(
            'home.retry'.tr(),
            style: AppTextStyles.font13Bold.copyWith(
              color: AppColors.white,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}

/// Opens the notifications screen and shows the unread count badge, which is
/// refreshed when the driver comes back.
class _NotificationBellWidget extends StatelessWidget {
  const _NotificationBellWidget();

  Future<void> _openNotifications(BuildContext context) async {
    await AppNavigator.push(const NotificationScreen());
    if (context.mounted) {
      context.read<UnreadNotificationsCountCubit>().fetchUnreadCount();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openNotifications(context),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AppContainer(
            padding: EdgeInsets.all(12.r),
            boxShadow: [],
            color: AppColors.notificationIconBackground,
            shape: BoxShape.circle,
            border: GradientBoxBorder(
              width: .5.w,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white, Colors.transparent, Colors.white],
              ),
            ),
            child: SvgPicture.asset(
              AppIcons.notificationBellIcon,
              width: 24.w,
              height: 24.h,
            ),
          ),
          PositionedDirectional(
            top: -2.h,
            end: -2.w,
            child: const _UnreadCountBadge(),
          ),
        ],
      ),
    );
  }
}

class _UnreadCountBadge extends StatelessWidget {
  const _UnreadCountBadge();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      UnreadNotificationsCountCubit,
      UnreadNotificationsCountState
    >(
      builder: (context, state) {
        final count = state is UnreadNotificationsCountSuccessState
            ? state.count
            : 0;
        if (count <= 0) return const SizedBox.shrink();

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          constraints: BoxConstraints(minWidth: 18.w, minHeight: 18.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.errorColor,
            shape: BoxShape.circle,
            // borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: AppColors.white, width: 1.w),
          ),
          child: Text(
            count > 99 ? '99+' : '$count',
            style: AppTextStyles.font10Bold.copyWith(color: AppColors.white),
          ),
        );
      },
    );
  }
}
