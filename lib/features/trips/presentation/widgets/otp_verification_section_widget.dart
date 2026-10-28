import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/fields/custom_field_otp.dart';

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
