import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_notifications_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/mark_notification_as_read_use_case.dart';

part 'get_notifications_state.dart';

class GetNotificationsCubit extends Cubit<GetNotificationsState> {
  GetNotificationsCubit() : super(GetNotificationsInitial());

  List<NotificationModel> notifications = [];

  final int _pageSize = 10;
  bool hasMore = true;
  bool isLoadingMore = false;

  Future<void> fetchNotifications() async {
    if (notifications.isNotEmpty) return;
    hasMore = true;
    notifications = [];
    emit(GetNotificationsLoadingState());
    await _fetchPage(isLoadMore: false);
  }

  Future<void> refreshNotifications() async {
    hasMore = true;
    isLoadingMore = false;
    notifications = [];
    emit(GetNotificationsLoadingState());
    await _fetchPage(isLoadMore: false);
  }

  Future<void> fetchNextPage() async {
    if (!hasMore || isLoadingMore) return;
    isLoadingMore = true;
    emit(GetNotificationsLoadingMoreState());
    await _fetchPage(isLoadMore: true);
  }

  Future<void> _fetchPage({required bool isLoadMore}) async {
    final result = await sl<GetNotificationsUseCase>()(
      GetNotificationsParams(
        skipCount: notifications.length,
        maxResultCount: _pageSize,
      ),
    );

    result.fold(
      (failure) {
        isLoadingMore = false;
        emit(GetNotificationsFailureState(failure.errMessage));
      },
      (newNotifications) {
        if (isLoadMore) {
          notifications.addAll(newNotifications);
        } else {
          notifications = newNotifications;
        }
        hasMore = newNotifications.length >= _pageSize;
        isLoadingMore = false;
        emit(GetNotificationsSuccessState(List.unmodifiable(notifications)));
      },
    );
  }

  Future<void> markAsRead(String id) async {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index == -1 || notifications[index].isRead) return;

    final result = await sl<MarkNotificationAsReadUseCase>()(id);

    result.fold((_) {}, (_) {
      notifications[index] = notifications[index].copyWith(isRead: true);
      emit(GetNotificationsSuccessState(List.unmodifiable(notifications)));
    });
  }
}
