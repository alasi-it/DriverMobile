import 'dart:async';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:isnad_worker/core/utils/logger/logger.dart';

import '../../local/cache/cache_helper.dart';
import '../../local/cache/cache_keys.dart';
import '../../local/notifications/local_notifications.dart';

class FirebaseNotifications {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  static RemoteMessage? initialMessage;

  static const String defaultTopic = 'AllUsers';

  static bool get _appNotificationsEnabled =>
      CacheHelper.get(CacheKeys.appNotificationEnabled) ?? false;

  static Future<void> initialize() async {
    try {
      await _handleNotificationPermissions();

      final token = await _fcm.getToken();
      if (token != null) await CacheHelper.save(CacheKeys.fcmToken, token);
      log('FCM TOKEN $token');

      // First launch: enable notifications by default so the user joins the broadcast topic.
      if (CacheHelper.get(CacheKeys.appNotificationEnabled) == null) {
        await CacheHelper.save(CacheKeys.appNotificationEnabled, true);
      }

      // Don't await: when FCM is unreachable the topic task keeps retrying
      // and would block app startup (initialize() is awaited before runApp).
      if (_appNotificationsEnabled) {
        unawaited(subscribeToTopic(defaultTopic));
      } else {
        unawaited(unsubscribeFromTopic(defaultTopic));
      }

      initialMessage = await _fcm.getInitialMessage();
      if (initialMessage != null) {
        AppLogger.info(
          'FCM → app launched from terminated state by notification',
          'Notification',
        );
        _handleNotificationTap(initialMessage!);
      }

      FirebaseMessaging.onMessage.listen(_handleNotificationForeground);
      FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);
      FirebaseMessaging.onBackgroundMessage(_handleNotificationBackground);
    } catch (e) {
      log('Error initializing Firebase Messaging: $e');
    }
  }

  static Future<void> _handleNotificationPermissions() async {
    await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      carPlay: false,
      provisional: false,
      announcement: false,
      criticalAlert: false,
    );
  }

  static Future<void> _handleNotificationTap(RemoteMessage msg) async {
    AppLogger.info(
      'FCM → notification tapped, data: ${msg.data}',
      'Notification',
    );
    LocalNotificationService.navigateNotification(msg.data);
  }

  static Future<void> _handleNotificationForeground(RemoteMessage msg) async {
    AppLogger.info(
      'FCM → message received in foreground, data: ${msg.data}',
      'Notification',
    );
    if (!_appNotificationsEnabled) {
      AppLogger.warning(
        'FCM → app notifications disabled, not displaying',
        'Notification',
      );
      return;
    }
    await LocalNotificationService.displayNotification(msg);
  }

  @pragma('vm:entry-point')
  static Future<void> _handleNotificationBackground(RemoteMessage msg) async {}

  static Future<void> subscribeToTopic(String topic) async {
    try {
      await _fcm.subscribeToTopic(topic);
      log('Subscribed to topic: $topic');
    } catch (e) {
      log('Failed to subscribe to topic $topic: $e');
    }
  }

  static Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _fcm.unsubscribeFromTopic(topic);
      log('Unsubscribed from topic: $topic');
    } catch (e) {
      log('Failed to unsubscribe from topic $topic: $e');
    }
  }
}
