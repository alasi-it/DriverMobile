import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:isnad_worker/core/constant/app_assets.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/helper/date_time_helper.dart';
import 'package:isnad_worker/core/utils/widgets/layout/app_container.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';

class NotificationCardWidget extends StatelessWidget {
  const NotificationCardWidget({
    super.key,
    required this.notification,
    this.onTap,
    this.onMarkAsRead,
  });

  final NotificationModel notification;
  final VoidCallback? onTap;
  final VoidCallback? onMarkAsRead;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.languageCode;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AppContainer(
        padding: EdgeInsets.all(16.w),
        borderRadius: BorderRadius.circular(20.r),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12.w,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [SvgPicture.asset(AppIcons.licencesIcon)],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 16.h,
                  children: [
                    Text(notification.title, style: AppTextStyles.font14Bold),
                    Text(
                      notification.message,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.font12Regular.copyWith(
                        color: AppColors.typographySubtitle,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          DateTimeHelper.formatDateTime(
                            notification.createdDate?.toLocal(),
                            locale,
                          ),
                          style: AppTextStyles.font14Regular,
                        ),
                        if (!notification.isRead)
                          GestureDetector(
                            onTap: onMarkAsRead,
                            child: Text(
                              'notifications.mark_as_read'.tr(),
                              style: AppTextStyles.font14Regular.copyWith(
                                color: AppColors.primary,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (!notification.isRead)
                Center(
                  child: AppContainer(
                    height: 12.h,
                    width: 12.w,
                    shape: BoxShape.circle,
                    color: AppColors.warningColor,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
