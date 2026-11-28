import 'package:flutter/material.dart';
import 'package:isnad_worker/core/routing/app_navigator.dart';
import 'package:isnad_worker/core/utils/auth/session_manager.dart';
import 'package:isnad_worker/core/utils/logger/logger.dart';
import 'package:isnad_worker/features/auth/presentation/screens/login_phone_screen.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';
import 'package:isnad_worker/features/notification/presentation/screens/notification_screen.dart';
import 'package:isnad_worker/features/trips/presentation/screens/trip_details_screen.dart';

class NotificationNavigator {
  NotificationNavigator._();

  static const String _tag = 'Notification';

  static Map<String, dynamic>? _pendingData;
  static bool _isHomeReady = false;
  static bool _redirectedToLogin = false;

  static void handleTap(Map<String, dynamic> data) {
    AppLogger.info('handleTap → data: $data', _tag);
    if (!_isHomeReady) {
      AppLogger.debug(
        'handleTap → home not ready yet, saving as pending',
        _tag,
      );
      _pendingData = data;
      return;
    }
    AppLogger.debug('handleTap → home is ready, navigating now', _tag);
    _navigate(data);
  }

  static void onHomeReady() {
    AppLogger.info(
      'onHomeReady → home is ready, pending: ${_pendingData ?? 'none'}',
      _tag,
    );
    _isHomeReady = true;
    final data = _pendingData;
    _pendingData = null;
    if (data != null) _navigate(data);
  }

  static Future<void> _navigate(Map<String, dynamic> data) async {
    if (!await SessionManager.isLoggedIn()) {
      if (_redirectedToLogin) {
        AppLogger.warning(
          '_navigate → still not logged in after login redirect, dropping notification',
          _tag,
        );
        _redirectedToLogin = false;
        return;
      }
      // Keep the tap pending until the driver logs in; MainHomeScreen calls
      // onHomeReady() after login, which opens it.
      AppLogger.warning(
        '_navigate → not logged in, saving as pending and redirecting to login',
        _tag,
      );
      _pendingData = data;
      _isHomeReady = false;
      _redirectedToLogin = true;
      AppNavigator.remove(const LoginPhoneScreen());
      return;
    }
    _redirectedToLogin = false;

    final String? referenceId = data['referenceId']?.toString();
    AppLogger.debug('_navigate → referenceId: "$referenceId"', _tag);

    final screen = _screenFor(referenceId);
    if (screen == null) {
      AppLogger.success('_navigate → opening NotificationScreen', _tag);
    }
    AppNavigator.push(screen ?? const NotificationScreen());
  }

  static bool canOpen(NotificationModel notification) =>
      _screenFor(notification.referenceId) != null;

  static void openNotification(NotificationModel notification) {
    final screen = _screenFor(notification.referenceId);
    if (screen != null) AppNavigator.push(screen);
  }

  static Widget? _screenFor(String? referenceId) {
    if (referenceId == null || referenceId.isEmpty) return null;
    return TripDetailsScreen(tripId: referenceId);
  }
}
