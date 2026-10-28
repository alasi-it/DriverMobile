import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/dialogs/show_app_bottom_sheet.dart';

class ImageSourceSheet {
  /// Asks for camera or gallery, then opens the picker. Null when the sheet is
  /// dismissed or the picker is cancelled.
  static Future<File?> pick(
    BuildContext context, {
    required String title,
    double maxWidth = 800,
  }) async {
    final source = await showAppBottomSheet<ImageSource>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => _ImageSourceContent(title: title),
    );
    if (source == null) return null;

    final file = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: maxWidth,
    );
    return file == null ? null : File(file.path);
  }
}

class _ImageSourceContent extends StatelessWidget {
  const _ImageSourceContent({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(100.r),
            ),
          ),

          16.verticalSpace,

          Text(title, style: AppTextStyles.font16SemiBold),

          20.verticalSpace,

          _SourceTile(
            icon: Icons.camera_alt_outlined,
            label: 'profile.Camera'.tr(),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),

          12.verticalSpace,

          _SourceTile(
            icon: Icons.photo_library_outlined,
            label: 'profile.Gallery'.tr(),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),

          20.verticalSpace,
        ],
      ),
    );
  }
}

class _SourceTile extends StatelessWidget {
  const _SourceTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22.sp),
            12.horizontalSpace,
            Text(label, style: AppTextStyles.font14Medium),
          ],
        ),
      ),
    );
  }
}
