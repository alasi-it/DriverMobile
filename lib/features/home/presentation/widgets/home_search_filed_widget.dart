import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';

/// Glass search pill with a round filter button next to it, laid over the
/// home top bar gradient.
class HomeSearchFiledWidget extends StatelessWidget {
  const HomeSearchFiledWidget({super.key, this.controller, this.onChanged});

  final TextEditingController? controller;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16.w,
      children: [
        Expanded(
          child: _SearchField(controller: controller, onChanged: onChanged),
        ),
        const _FilterButton(),
      ],
    );
  }
}

GradientBoxBorder get _glassBorder => GradientBoxBorder(
  width: .5.w,
  gradient: const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Colors.white, Colors.transparent, Colors.white],
  ),
);

class _SearchField extends StatelessWidget {
  const _SearchField({this.controller, this.onChanged});

  final TextEditingController? controller;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppTextStyles.font13Regular.copyWith(
      color: AppColors.white,
    );
    return AppContainer(
      padding: EdgeInsets.all(12.r),
      color: AppColors.searchFieldBackground,
      borderRadius: BorderRadius.circular(32.r),
      boxShadow: [],
      border: _glassBorder,
      child: SizedBox(
        height: 24.h,
        child: Row(
          spacing: 10.w,
          children: [
            SvgPicture.asset(
              AppIcons.searchIcon,
              width: 16.w,
              height: 16.h,
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
            ),
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                cursorColor: AppColors.white,
                textInputAction: TextInputAction.search,
                style: textStyle,
                // Every border is set so the app's outlined input theme
                // doesn't draw a box inside the pill.
                decoration: InputDecoration(
                  hintText: 'home.search'.tr(),
                  hintStyle: textStyle,
                  filled: false,
                  isCollapsed: true,
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton();

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: EdgeInsets.all(12.r),
      color: AppColors.searchFieldBackground,
      shape: BoxShape.circle,
      boxShadow: [],
      border: _glassBorder,
      child: SvgPicture.asset(
        AppIcons.mageFilter,
        width: 24.w,
        height: 24.h,
        colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
      ),
    );
  }
}
