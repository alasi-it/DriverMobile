import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/dialogs/image_source_sheet.dart';
import 'package:isnad_worker/core/utils/widgets/images/cached_image_widget.dart';

class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({
    super.key,
    required this.name,
    required this.phone,
    this.imageUrl,
    this.cacheKey,
    this.fileImage,
    this.onImageChanged,
  });

  final String name;
  final String phone;
  final String? imageUrl;
  final String? cacheKey;
  final File? fileImage;
  final Function(File image)? onImageChanged;

  Future<void> _pickImage(BuildContext context) async {
    final image = await ImageSourceSheet.pick(
      context,
      title: 'profile.Change_Profile_Photo'.tr(),
    );
    if (image != null) onImageChanged?.call(image);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: AlignmentDirectional.bottomCenter,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primaryBorderSoft,
                  width: 3.w,
                ),
              ),
              child: ClipOval(
                child: fileImage != null
                    ? Image.file(
                        fileImage!,
                        fit: BoxFit.cover,
                        width: 120.w,
                        height: 120.h,
                      )
                    : CachedImageWidget(
                        imageUrl: imageUrl,
                        cacheKey: cacheKey,
                        fallbackAsset: AppImages.defaultImage,
                      ),
              ),
            ),

            PositionedDirectional(
              start: 4.w,
              child: GestureDetector(
                onTap: () => _pickImage(context),
                child: SvgPicture.asset(
                  AppIcons.editPhotoIcon,
                  width: 40.w,
                  height: 40.h,
                ),
              ),
            ),
          ],
        ),

        12.verticalSpace,

        Text(name, style: AppTextStyles.font18Medium),

        8.verticalSpace,

        Text(
          phone,
          style: AppTextStyles.font12Regular.copyWith(
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}
