import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isnad_worker/core/style/app_colors.dart';
import 'package:isnad_worker/core/style/text_styles.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';
import 'package:isnad_worker/core/utils/widgets/layout/custom_app_bar.dart';
import 'package:isnad_worker/core/utils/widgets/status/custom_empty.dart';
import 'package:isnad_worker/core/utils/widgets/status/error_widget_with_msg.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/presentation/manager/get_notifications_cubit.dart';
import 'package:isnad_worker/features/notification/presentation/widgets/notification_details_sheet_widget.dart';
import 'package:isnad_worker/features/notification/presentation/widgets/notifications_list_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetNotificationsCubit()..fetchNotifications(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'notifications.title'.tr(),
          actions: const [_MarkAllAsReadButton()],
        ),
        body: const _NotificationsBody(),
      ),
    );
  }
}

/// Shown only while some loaded notification is still unread.
class _MarkAllAsReadButton extends StatelessWidget {
  const _MarkAllAsReadButton();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetNotificationsCubit, GetNotificationsState>(
      builder: (context, state) {
        final cubit = context.read<GetNotificationsCubit>();
        if (state is GetNotificationsMarkingAllAsReadState) {
          return SizedBox(
            width: 20.w,
            height: 20.w,
            child: CircularProgressIndicator(
              strokeWidth: 2.w,
              color: AppColors.primary,
            ),
          );
        }
        if (!cubit.notifications.any((n) => !n.isRead)) {
          return const SizedBox.shrink();
        }
        return GestureDetector(
          onTap: cubit.markAllAsRead,
          child: Text(
            'notifications.mark_all_as_read'.tr(),
            style: AppTextStyles.font14Regular.copyWith(
              color: AppColors.primary,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.primary,
            ),
          ),
        );
      },
    );
  }
}

/// Renders the loading, error, empty and paginated list states.
class _NotificationsBody extends StatelessWidget {
  const _NotificationsBody();

  /// Placeholder cards rendered under [Skeletonizer] while notifications load.
  static final List<NotificationModel> _skeletonNotifications = List.generate(
    4,
    (index) => NotificationModel(
      id: '$index',
      title: 'Loading notification title',
      message: 'Loading notification message placeholder text',
      isRead: false,
      requiresAction: false,
      createdDate: DateTime(2026),
    ),
  );

  void _open(BuildContext context, NotificationModel notification) {
    context.read<GetNotificationsCubit>().markAsRead(notification.id);
    NotificationDetailsSheetWidget.show(context, notification: notification);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: context.read<GetNotificationsCubit>().refreshNotifications,
      child: BlocConsumer<GetNotificationsCubit, GetNotificationsState>(
        listener: (context, state) {
          if (state is GetNotificationsLoadMoreFailureState) {
            AppToast.error(state.message);
          } else if (state is GetNotificationsMarkAllAsReadFailureState) {
            AppToast.error(state.message);
          }
        },
        builder: (context, state) {
          final cubit = context.read<GetNotificationsCubit>();
          if (state is GetNotificationsInitial ||
              state is GetNotificationsLoadingState) {
            return Skeletonizer(
              ignorePointers: true,
              child: NotificationsListView(
                notifications: _skeletonNotifications,
              ),
            );
          } else if (state is GetNotificationsFailureState) {
            return Center(
              child: ErrorWidgetWithMsg(
                msg: state.message,
                onRetry: cubit.refreshNotifications,
              ),
            );
          } else if (cubit.notifications.isEmpty) {
            return CustomEmpty(
              scrollable: true,
              text: 'notifications.no_notification'.tr(),
            );
          }
          return NotificationsListView(
            notifications: cubit.notifications,
            isLoadingMore: state is GetNotificationsLoadingMoreState,
            onLoadMore: cubit.fetchNextPage,
            onTap: (notification) => _open(context, notification),
            onMarkAsRead: (notification) => cubit.markAsRead(notification.id),
          );
        },
      ),
    );
  }
}
