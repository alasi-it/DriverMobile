import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/network/connectivity/network_cubit.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';

class _NoInternetAlertDialog extends StatefulWidget {
  const _NoInternetAlertDialog();

  @override
  State<_NoInternetAlertDialog> createState() => _NoInternetAlertDialogState();
}

class _NoInternetAlertDialogState extends State<_NoInternetAlertDialog> {
  bool _isRetrying = false;

  Future<void> _retry() async {
    setState(() => _isRetrying = true);
    await NetworkCubit.get(context).checkConnectivity();
    if (mounted) setState(() => _isRetrying = false);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BlocListener<NetworkCubit, NetworkState>(
        listener: (context, state) {
          if (state.isConnected) Navigator.of(context).pop(true);
        },
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.backgroundPrimary,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppColors.errorBorder, width: 1.w),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  size: 48.sp,
                  color: AppColors.errorForeground,
                ),
                SizedBox(height: 16.h),
                Text(
                  'no_internet.title'.tr(),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.font18Bold,
                ),
                SizedBox(height: 8.h),
                Text(
                  'no_internet.subtitle'.tr(),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.font14Regular.copyWith(
                    color: AppColors.typographySubtitle,
                  ),
                ),
                SizedBox(height: 24.h),
                CustomButton(
                  title: _isRetrying
                      ? 'no_internet.checking'.tr()
                      : 'no_internet.retry'.tr(),
                  loading: _isRetrying,
                  onTap: _retry,
                  bgColor: AppColors.errorColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<bool?> showNoInternetDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const _NoInternetAlertDialog(),
  );
}
