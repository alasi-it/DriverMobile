import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/enums/pod_method_enum.dart';
import 'package:isnad_worker/core/utils/widgets/fields/custom_field_otp.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/core/utils/widgets/layout/status_badge_widget.dart';

class DeliverySheetHeaderRow extends StatelessWidget {
  const DeliverySheetHeaderRow({
    super.key,
    required this.orderId,
    required this.podMethod,
  });

  final String orderId;
  final PodMethod podMethod;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          spacing: 12.w,
          children: [
            AppContainer(
              alignment: Alignment.center,
              padding: EdgeInsets.all(8.r),
              shape: BoxShape.circle,
              boxShadow: [],
              color: AppColors.errorSurface,
              child: SvgPicture.asset(
                AppIcons.warningTriangleIcon,
                color: AppColors.errorForeground,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'trips.delivery_sheet.title'.tr(),
                  style: AppTextStyles.font12Medium.copyWith(
                    color: AppColors.typographySubtitle,
                  ),
                ),
                Text(
                  orderId,
                  style: AppTextStyles.font16Bold.copyWith(
                    color: AppColors.typographyHeading,
                  ),
                ),
              ],
            ),
          ],
        ),
        StatusBadgeWidget(
          color: podMethod.badgeColor,
          labelKey: podMethod.badgeLabelKey,
        ),
      ],
    );
  }
}

class DeliveryConfirmationSuccessView extends StatelessWidget {
  const DeliveryConfirmationSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 24.h),
        child: Column(
          spacing: 16.h,
          children: [
            AppContainer(
              width: 72.w,
              height: 72.w,
              alignment: Alignment.center,
              padding: EdgeInsets.zero,
              color: AppColors.primary500,
              borderRadius: BorderRadius.circular(16.r),
              child: Icon(
                Icons.check_rounded,
                color: AppColors.white,
                size: 36.sp,
              ),
            ),
            Text(
              'trips.delivery_sheet.success_message'.tr(),
              style: AppTextStyles.font18Bold,
            ),
          ],
        ),
      ),
    );
  }
}

class OtpVerificationSection extends StatelessWidget {
  const OtpVerificationSection({
    super.key,
    required this.controller,
    required this.onCompleted,
  });

  final TextEditingController controller;
  final VoidCallback onCompleted;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        Text(
          'trips.delivery_sheet.otp_title'.tr(),
          style: AppTextStyles.font16Medium,
        ),
        Text(
          'trips.delivery_sheet.otp_subtitle'.tr(),
          style: AppTextStyles.font13Regular.copyWith(
            color: AppColors.typographySubtitle,
          ),
        ),
        SizedBox(height: 8.h),
        CustomFieldOtp(
          controller: controller,
          keyboardType: TextInputType.number,
          onComplete: onCompleted,
          radius: 8.r,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }
}

class PhotoProofSection extends StatelessWidget {
  const PhotoProofSection({super.key, required this.onPick, this.image});

  final VoidCallback onPick;
  final File? image;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        Text(
          'trips.delivery_sheet.photo_title'.tr(),
          style: AppTextStyles.font16Medium,
        ),
        Text(
          'trips.delivery_sheet.photo_subtitle'.tr(),
          style: AppTextStyles.font13Regular.copyWith(
            color: AppColors.typographySubtitle,
          ),
        ),
        SizedBox(height: 8.h),
        InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: onPick,
          child: AppContainer(
            width: double.infinity,
            height: 160.h,
            alignment: Alignment.center,
            padding: EdgeInsets.zero,
            boxShadow: [],
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.border, width: 1.w),
            child: image != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.file(
                      image!,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8.h,
                    children: [
                      Icon(
                        Icons.photo_camera_outlined,
                        size: 32.sp,
                        color: AppColors.textMuted,
                      ),
                      Text(
                        'trips.delivery_sheet.photo_pick'.tr(),
                        style: AppTextStyles.font14Regular.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
