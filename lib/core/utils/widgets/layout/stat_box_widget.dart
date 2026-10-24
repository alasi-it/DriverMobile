import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';

/// A tinted box with a bold [value] above a translated [labelKey].
class StatBoxWidget extends StatelessWidget {
  const StatBoxWidget({
    super.key,
    required this.value,
    required this.labelKey,
    required this.backgroundColor,
    required this.valueColor,
  });

  final String value;
  final String labelKey;
  final Color backgroundColor;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      color: backgroundColor,
      boxShadow: [],
      borderRadius: BorderRadius.circular(14.r),
      child: Column(
        spacing: 2.h,
        children: [
          Text(
            value,
            style: AppTextStyles.font18Bold.copyWith(color: valueColor),
          ),
          Text(
            labelKey.tr(),
            style: AppTextStyles.font12Regular.copyWith(
              color: AppColors.typographySubtitle,
            ),
          ),
        ],
      ),
    );
  }
}
