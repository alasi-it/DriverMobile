import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';

class PhotoProofSection extends StatelessWidget {
  const PhotoProofSection({
    super.key,
    required this.onPick,
    this.image,
    this.uploading = false,
  });

  final VoidCallback? onPick;
  final File? image;
  final bool uploading;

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
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.file(image!, fit: BoxFit.cover),
                        if (uploading)
                          const ColoredBox(
                            color: Colors.black38,
                            child: Center(child: CircularProgressIndicator()),
                          ),
                      ],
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
