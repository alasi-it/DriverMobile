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
import 'package:isnad_worker/core/utils/widgets/images/cached_image_widget.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/features/home/presentation/manager/home_trips_cubit/home_trips_cubit.dart';
import 'package:isnad_worker/features/home/presentation/widgets/home_search_filed_widget.dart';
import 'package:isnad_worker/features/notification/presentation/screens/notification_screen.dart';
import 'package:isnad_worker/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeTopBarWidget extends StatelessWidget {
  const HomeTopBarWidget({super.key, required this.searchController});

  final TextEditingController searchController;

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
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BlocConsumer<ProfileCubit, ProfileState>(
                listener: (context, state) {
                  // TODO: implement listener
                },
                builder: (context, state) {
                  if (state is GetProfileLoadingState) {
                    return Skeletonizer(
                      ignorePointers: true,

                      child: _TopBarWidget(
                        image: AppImages.defaultImage,
                        fullName: '',
                      ),
                    );
                  } else if (state is GetProfileErrorState) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'home.profile_error'.tr(),
                            style: AppTextStyles.font13Regular,
                          ),
                          SizedBox(height: 12),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                            ),
                            onPressed: () {
                              context.read<ProfileCubit>().getProfile();
                            },
                            child: Text(
                              'home.retry'.tr(),

                              style: AppTextStyles.font13Regular,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    var model = context.read<ProfileCubit>().userModel;

                    return _TopBarWidget(
                      image: AppImages.defaultImage,
                      fullName: model.fullName ?? '',
                    );
                    // return _TopBarWidget(
                    //   image: (model.profilePicture?.isNotEmpty ?? false)
                    //       ? model.profilePicture!
                    //       : AppImages.defaultImage,
                    //   fullName: model.name ?? '',
                    // );
                  }
                },
              ),

              SizedBox(height: 16.h),
              HomeSearchFiledWidget(
                controller: searchController,
                onChanged: context.read<HomeTripsCubit>().search,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBarWidget extends StatelessWidget {
  const _TopBarWidget({required this.fullName, required this.image});
  final String fullName;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6.w,
      children: [
        GestureDetector(
          onTap: () async {},
          child: ClipOval(
            child: CachedImageWidget(
              imageUrl: image,
              width: 48.w,
              height: 48.w,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Expanded(
          child: Column(
            spacing: 8.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'home.welcome_with_name'.tr(
                  namedArgs: {'name': fullName ?? 'demo.user_first_name'.tr()},
                ),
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

        const _NotificationBellWidget(),
      ],
    );
  }
}

class _NotificationBellWidget extends StatelessWidget {
  const _NotificationBellWidget();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigator.push(NotificationScreen());
      },
      child: AppContainer(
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
    );
  }
}
