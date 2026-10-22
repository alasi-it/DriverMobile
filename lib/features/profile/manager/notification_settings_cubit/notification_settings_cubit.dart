import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isnad_worker/core/network/local/cache/cache_helper.dart';
import 'package:isnad_worker/core/network/local/cache/cache_keys.dart';
import 'package:isnad_worker/core/network/remote/firebase/firebase_messaging.dart';

part 'notification_settings_state.dart';

class NotificationSettingsCubit extends Cubit<NotificationSettingsState> {
  NotificationSettingsCubit() : super(NotificationSettingsInitial());

  static NotificationSettingsCubit get(BuildContext context) =>
      BlocProvider.of(context);

  bool smsEnabled = true;
  bool appNotificationEnabled = false;

  void getSettings() {
    smsEnabled = CacheHelper.get(CacheKeys.smsNotificationEnabled) ?? true;
    appNotificationEnabled =
        CacheHelper.get(CacheKeys.appNotificationEnabled) ?? false;
    emit(NotificationSettingsChanged());
  }

  Future<void> toggleSms(bool value) async {
    smsEnabled = value;
    emit(NotificationSettingsChanged());
    await CacheHelper.save(CacheKeys.smsNotificationEnabled, value);
  }

  Future<void> toggleAppNotification(bool value) async {
    appNotificationEnabled = value;
    emit(NotificationSettingsChanged());
    await CacheHelper.save(CacheKeys.appNotificationEnabled, value);
    if (value) {
      await FirebaseNotifications.subscribeToTopic(
        FirebaseNotifications.defaultTopic,
      );
    } else {
      await FirebaseNotifications.unsubscribeFromTopic(
        FirebaseNotifications.defaultTopic,
      );
    }
  }
}
