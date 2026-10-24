import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/dialogs/show_app_bottom_sheet.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:lottie/lottie.dart';

class ExitAppSheet {
  static void show(BuildContext context) {
    showAppBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => const _ExitAppContent(),
    );
  }
}

class _ExitAppContent extends StatelessWidget {
  const _ExitAppContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20.h),

            LottieBuilder.asset(
              AppLottie.exit,
              delegates: AppColors.isDark()
                  ? LottieDelegates(
                      values: [
                        ValueDelegate.color(const [
                          '**',
                        ], value: AppColors.white),
                        ValueDelegate.strokeColor(const [
                          '**',
                        ], value: AppColors.white),
                      ],
                    )
                  : null,
            ),
            SizedBox(height: 28.h),

            /// Title
            Text(
              'exit_app.title'.tr(),
              textAlign: TextAlign.center,
              style: AppTextStyles.font18Bold.copyWith(
                color: AppColors.typographyHeading,
              ),
            ),

            SizedBox(height: 28.h),

            /// Buttons
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    title: 'exit_app.cancel'.tr(),
                    onTap: () => Navigator.pop(context),
                    bgColor: AppColors.cardBackground,
                    textColor: AppColors.primary,
                    borderColor: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                    textSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: CustomButton(
                    title: 'exit_app.exit'.tr(),
                    onTap: () => SystemNavigator.pop(),
                    bgColor: AppColors.errorColor,
                    textColor: AppColors.buttonLabel,
                    borderRadius: BorderRadius.circular(8),
                    textSize: 14,
                    fontWeight: FontWeight.w400,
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
