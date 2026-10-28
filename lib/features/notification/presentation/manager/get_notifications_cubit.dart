import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/helper/throttler.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_notifications_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/mark_all_notifications_as_read_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/mark_notification_as_read_use_case.dart';

part 'get_notifications_state.dart';

class GetNotificationsCubit extends Cubit<GetNotificationsState> {
  GetNotificationsCubit() : super(GetNotificationsInitial());

  List<NotificationModel> notifications = [];

  final int _pageSize = 10;
  static const Duration _loadMoreThrottle = Duration(milliseconds: 500);
  final Throttler _loadMoreThrottler = Throttler(_loadMoreThrottle);
  bool hasMore = true;
  bool isLoadingMore = false;

  Future<void> fetchNotifications() async {
    if (notifications.isNotEmpty) return;
    await refreshNotifications();
  }

  Future<void> refreshNotifications() async {
    hasMore = true;
    isLoadingMore = false;
    notifications = [];
    emit(GetNotificationsLoadingState());
    await _fetchPage(isLoadMore: false);
  }

  /// Called on every scroll frame near the end of the list, so requests are
  /// throttled to one per [_loadMoreThrottle].
  void fetchNextPage() {
    if (!hasMore || isLoadingMore || state is GetNotificationsLoadingState) {
      return;
    }
    _loadMoreThrottler.run(_fetchNextPage);
  }

  Future<void> _fetchNextPage() async {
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
    if (isClosed) return;

    result.fold(
      (failure) {
        isLoadingMore = false;
        emit(
          isLoadMore
              ? GetNotificationsLoadMoreFailureState(failure.errMessage)
              : GetNotificationsFailureState(failure.errMessage),
        );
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
    if (isClosed) return;

    result.fold((_) {}, (_) {
      notifications[index] = notifications[index].copyWith(isRead: true);
      emit(GetNotificationsSuccessState(List.unmodifiable(notifications)));
    });
  }

  Future<void> markAllAsRead() async {
    if (state is GetNotificationsMarkingAllAsReadState) return;
    emit(GetNotificationsMarkingAllAsReadState());

    final result = await sl<MarkAllNotificationsAsReadUseCase>()(NoParams());
    if (isClosed) return;

    result.fold(
      (failure) =>
          emit(GetNotificationsMarkAllAsReadFailureState(failure.errMessage)),
      (_) {
        notifications = [
          for (final n in notifications)
            n.isRead ? n : n.copyWith(isRead: true),
        ];
        emit(GetNotificationsSuccessState(List.unmodifiable(notifications)));
      },
    );
  }
}
