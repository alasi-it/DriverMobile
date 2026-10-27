import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/app_dimensions.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/presentation/widgets/notification_card_widget.dart';

/// Displays [notifications] as a separated, scrollable list.
/// Calls [onLoadMore] when the user scrolls near the end of the list.
class NotificationsListView extends StatelessWidget {
  const NotificationsListView({
    super.key,
    required this.notifications,
    this.onTap,
    this.onMarkAsRead,
    this.onLoadMore,
    this.isLoadingMore = false,
  });

  final List<NotificationModel> notifications;
  final ValueChanged<NotificationModel>? onTap;
  final ValueChanged<NotificationModel>? onMarkAsRead;
  final VoidCallback? onLoadMore;
  final bool isLoadingMore;

  bool _onScroll(ScrollUpdateNotification notification) {
    if (onLoadMore != null &&
        notification.depth == 0 &&
        (notification.scrollDelta ?? 0) > 0 &&
        notification.metrics.extentAfter < 300.h) {
      onLoadMore!();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: _onScroll,
      child: ListView.separated(
        padding: AppPadding.symmetric(),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: notifications.length + (isLoadingMore ? 1 : 0),
        separatorBuilder: (_, _) => SizedBox(height: 16.h),
        itemBuilder: (context, index) {
          if (index == notifications.length) {
            return Center(
              child: SizedBox(
                width: 26.w,
                height: 26.h,
                child: CircularProgressIndicator(
                  strokeWidth: 3.w,
                  color: AppColors.primary,
                ),
              ),
            );
          }
          final notification = notifications[index];
          return NotificationCardWidget(
            notification: notification,
            onTap: () => onTap?.call(notification),
            onMarkAsRead: () => onMarkAsRead?.call(notification),
          );
        },
      ),
    );
  }
}
