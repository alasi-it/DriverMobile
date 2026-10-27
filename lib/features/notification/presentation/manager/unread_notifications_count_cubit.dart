import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/usecase/usecase.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/notification/domain/use_case/get_unread_notifications_count_use_case.dart';

part 'unread_notifications_count_state.dart';

class UnreadNotificationsCountCubit
    extends Cubit<UnreadNotificationsCountState> {
  UnreadNotificationsCountCubit() : super(UnreadNotificationsCountInitial());

  Future<void> fetchUnreadCount() async {
    final result = await sl<GetUnreadNotificationsCountUseCase>()(NoParams());
    if (isClosed) return;

    result.fold(
      (failure) =>
          emit(UnreadNotificationsCountFailureState(failure.errMessage)),
      (count) => emit(UnreadNotificationsCountSuccessState(count)),
    );
  }
}
