import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:lottie/lottie.dart';

final RegExp _rawTechnicalErrorPattern = RegExp(
  r"is not a subtype of|nosuchmethoderror|null check operator|formatexception|instance of '|range error|#\d+\s+package:",
  caseSensitive: false,
);

enum _ErrorCategory { noInternet, timeout, generic }

_ErrorCategory _categorize(String msg) {
  if (msg == 'failure.no_internet'.tr() ||
      msg == 'failure.dio.connection_error'.tr()) {
    return _ErrorCategory.noInternet;
  }
  if (msg == 'failure.dio.connection_timeout'.tr() ||
      msg == 'failure.dio.send_timeout'.tr() ||
      msg == 'failure.dio.receive_timeout'.tr()) {
    return _ErrorCategory.timeout;
  }
  return _ErrorCategory.generic;
}

class ErrorWidgetWithMsg extends StatelessWidget {
  const ErrorWidgetWithMsg({super.key, required this.msg, this.onRetry});
  final String msg;
  final VoidCallback? onRetry;

  String get _displayMsg {
    if (!kDebugMode && _rawTechnicalErrorPattern.hasMatch(msg)) {
      return 'failure.unexpected_error'.tr();
    }
    return msg;
  }

  Widget _buildIllustration() {
    switch (_categorize(msg)) {
      case _ErrorCategory.noInternet:
        return
        // LottieBuilder.asset(
        //       AppLottie.wifiOff,
        //       height: 120.h,
        //       width: 120.w,
        //     ) ??
        Icon(
          Icons.wifi_off_rounded,
          size: 96.sp,
          color: AppColors.errorForeground,
        );
      case _ErrorCategory.timeout:
        return Icon(
          Icons.hourglass_disabled_rounded,
          size: 96.sp,
          color: AppColors.errorForeground,
        );
      case _ErrorCategory.generic:
        return Lottie.asset(AppLottie.error, fit: BoxFit.contain);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 220,
          height: 220,
          child: Center(child: _buildIllustration()),
        ),
        Text(
          _displayMsg,
          textAlign: TextAlign.center,
          style: AppTextStyles.font14Regular.copyWith(
            color: AppColors.errorText,
          ),
        ),
        if (onRetry != null) ...[
          16.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: CustomButton(title: 'core.reload'.tr(), onTap: onRetry),
          ),
        ],
      ],
    );
  }
}
