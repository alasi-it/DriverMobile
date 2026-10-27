import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/network/local/notifications/notification_navigator.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/helper/date_time_helper.dart';
import 'package:isnad_worker/core/utils/widgets/buttons/custom_button.dart';
import 'package:isnad_worker/core/utils/widgets/icons/custom_icon.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';

class NotificationDetailsSheetWidget extends StatelessWidget {
  const NotificationDetailsSheetWidget({super.key, required this.notification});

  final NotificationModel notification;

  static Future<void> show(
    BuildContext context, {
    required NotificationModel notification,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) =>
          NotificationDetailsSheetWidget(notification: notification),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.languageCode;

    return SafeArea(
      child: AppContainer(
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 20.h,
          bottom: 16.h,
        ),
        boxShadow: [AppDimensions.sheetShadow],
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20.h,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12.w,
              children: [
                CustomIcon(
                  icon: AppIcons.startActionIcon,
                  width: 24.w,
                  height: 24.h,
                  padding: 8.r,
                  color: AppColors.warningColor,
                  bgColor: AppColors.warningSurface,
                  borderColor: AppColors.warningColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6.h,
                    children: [
                      Text(notification.title, style: AppTextStyles.font16Bold),
                      Text(
                        DateTimeHelper.formatDateTime(
                          notification.createdDate?.toLocal(),
                          locale,
                        ),
                        style: AppTextStyles.font12Regular.copyWith(
                          color: AppColors.typographySubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Flexible(
              child: SingleChildScrollView(
                child: Text(
                  notification.message,
                  style: AppTextStyles.font14Regular.copyWith(
                    color: AppColors.typographySubtitle,
                    height: 1.6,
                  ),
                ),
              ),
            ),
            Row(
              spacing: 12.w,
              children: [
                if (NotificationNavigator.canOpen(notification))
                  Expanded(
                    child: CustomButton(
                      title: 'notifications.view_trip'.tr(),
                      bgColor: AppColors.primary,
                      onTap: () {
                        Navigator.of(context).pop();
                        NotificationNavigator.openNotification(notification);
                      },
                    ),
                  ),
                Expanded(
                  child: CustomButton(
                    title: 'notifications.close'.tr(),
                    bgColor: AppColors.cardBackground,
                    textColor: AppColors.typographyHeading,
                    borderColor: AppColors.border,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
