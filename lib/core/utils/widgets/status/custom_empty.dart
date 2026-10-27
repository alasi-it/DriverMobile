import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/images/custom_svg.dart';

/// Shared empty state: an illustration, an optional [title] and a message.
///
/// Set [scrollable] when it's the child of a [RefreshIndicator] so
/// pull-to-refresh keeps working while there's nothing to show.
class CustomEmpty extends StatelessWidget {
  const CustomEmpty({
    super.key,
    this.svg,
    this.text,
    this.image,
    this.title,
    this.topSpace,
    this.scrollable = false,
  });

  final String? svg;
  final String? text;
  final String? title;
  final String? image;
  final double? topSpace;
  final bool scrollable;

  /// Turns the default line-art illustration (black strokes, white fills)
  /// into [color] strokes on a transparent background, so it stays visible
  /// on dark surfaces.
  static ColorFilter _lineArtFilter(Color color) => ColorFilter.matrix([
    // dart format off
    0, 0, 0, 0, color.r * 255,
    0, 0, 0, 0, color.g * 255,
    0, 0, 0, 0, color.b * 255,
    -1, 0, 0, 1, 0,
    // dart format on
  ]);

  Widget _buildIllustration() {
    if (svg != null) return CustomSvg(svg: svg!, height: 260.h);
    if (image != null) return Image.asset(image!, height: 260.h);
    return ColorFiltered(
      colorFilter: _lineArtFilter(AppColors.iconPrimary),
      child: Image.asset(AppImages.emptyImage, height: 260.h),
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = Column(
      children: [
        SizedBox(width: double.infinity, height: topSpace ?? 125.h),
        _buildIllustration(),
        if (title != null) ...[
          SizedBox(height: 24.h),
          Text(
            title!,
            textAlign: TextAlign.center,
            style: AppTextStyles.font16Bold.copyWith(
              color: AppColors.typographyHeading,
            ),
          ),
        ],
        SizedBox(height: 6.h),
        Text(
          text ?? 'core.no_content'.tr(),
          textAlign: TextAlign.center,
          style: AppTextStyles.font14Medium.copyWith(
            color: AppColors.typographySubtitle,
          ),
        ),
      ],
    );
    if (!scrollable) return content;
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: content,
    );
  }
}
