import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/helper/clipboard_helper.dart';

class ProfileInfoItemWidget extends StatelessWidget {
  const ProfileInfoItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.valueMaxLines = 1,
    this.copyable = true,
  });

  final String icon;
  final String title;
  final String value;
  final int valueMaxLines;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(icon),

        SizedBox(width: 12.w),

        Expanded(
          child: Text(
            title,
            style: AppTextStyles.font14Medium.copyWith(
              color: AppColors.primary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        SizedBox(width: 8.w),

        Expanded(
          flex: 1,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: copyable ? () => ClipboardHelper.copy(value) : null,
            child: Text(
              value,
              style: AppTextStyles.font14Medium.copyWith(
                color: AppColors.typographySubtitle,
              ),
              maxLines: valueMaxLines,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
            ),
          ),
        ),
      ],
    );
  }
}
