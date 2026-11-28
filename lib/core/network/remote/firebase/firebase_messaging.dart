import 'dart:async';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:isnad_worker/core/services/push_device_service.dart';
import 'package:isnad_worker/core/utils/logger/logger.dart';

import '../../local/cache/cache_helper.dart';
import '../../local/cache/cache_keys.dart';
import '../../local/notifications/local_notifications.dart';

class FirebaseNotifications {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  static RemoteMessage? initialMessage;

  static const String defaultTopic = 'AllUsers';

  static String? _token;

  static bool get _appNotificationsEnabled =>
      CacheHelper.get(CacheKeys.appNotificationEnabled) ?? false;

  static Future<void> initialize() async {
    try {
      _token = CacheHelper.get(CacheKeys.fcmToken);
      _fcm.onTokenRefresh.listen(_onTokenRefresh);

      await _handleNotificationPermissions();

      unawaited(
        _fetchToken().then((token) => PushDeviceService.register(token: token)),
      );

      if (CacheHelper.get(CacheKeys.appNotificationEnabled) == null) {
        await CacheHelper.save(CacheKeys.appNotificationEnabled, true);
      }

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

  static Future<String?> getToken() async => _token ?? await _fetchToken();

  static Future<String?> _fetchToken() async {
    try {
      final token = await _fcm.getToken().timeout(const Duration(seconds: 5));
      if (token != null) await _saveToken(token);
    } catch (e) {
      log('Failed to get FCM token: $e');
    }
    return _token;
  }

  static Future<void> _saveToken(String token) async {
    _token = token;
    log('FCM TOKEN $token');
    await CacheHelper.save(CacheKeys.fcmToken, token);
  }

  static Future<void> _onTokenRefresh(String token) async {
    await _saveToken(token);
    await PushDeviceService.register(token: token);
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
