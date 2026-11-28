import 'dart:async';
import 'dart:io';

import 'package:isnad_worker/core/network/remote/firebase/firebase_messaging.dart';
import 'package:isnad_worker/core/utils/auth/session_manager.dart';
import 'package:isnad_worker/core/utils/logger/logger.dart';
import 'package:isnad_worker/core/utils/service_locator/service_locator.dart';
import 'package:isnad_worker/features/notification/domain/use_case/register_push_device_use_case.dart';
import 'package:isnad_worker/features/notification/domain/use_case/unregister_push_device_use_case.dart';

class PushDeviceService {
  PushDeviceService._();

  static const String _tag = 'PushDevice';

  static String? _registeredToken;

  static const Duration _unregisterTimeout = Duration(seconds: 5);

  static String get _platform => Platform.isIOS ? 'ios' : 'android';

  static Future<void> register({String? token, bool force = false}) async {
    if (force) _registeredToken = null;
    try {
      if (!await SessionManager.isLoggedIn()) return;

      final fcmToken = token ?? await FirebaseNotifications.getToken();
      if (fcmToken == null || fcmToken.isEmpty) {
        AppLogger.warning('No FCM token yet, skipping registration', _tag);
        return;
      }
      if (fcmToken == _registeredToken) return;

      _registeredToken = fcmToken;
      final result = await sl<RegisterPushDeviceUseCase>()(
        RegisterPushDeviceParams(token: fcmToken, platform: _platform),
      );
      result.fold((failure) {
        if (_registeredToken == fcmToken) _registeredToken = null;
        AppLogger.warning(
          'Failed to register push device: ${failure.errMessage}',
          _tag,
        );
      }, (_) => AppLogger.success('Push device registered ($_platform)', _tag));
    } catch (e, st) {
      _registeredToken = null;
      AppLogger.error('Failed to register push device', e, st, _tag);
    }
  }

  static Future<void> unregister() async {
    final registered = _registeredToken;
    _registeredToken = null;
    try {
      await _unregister(registered).timeout(_unregisterTimeout);
    } catch (e, st) {
      AppLogger.error('Failed to unregister push device', e, st, _tag);
    }
  }

  static Future<void> _unregister(String? registered) async {
    if (!await SessionManager.isLoggedIn()) return;

    final fcmToken = registered ?? await FirebaseNotifications.getToken();
    if (fcmToken == null || fcmToken.isEmpty) return;

    final result = await sl<UnregisterPushDeviceUseCase>()(fcmToken);
    result.fold(
      (failure) => AppLogger.warning(
        'Failed to unregister push device: ${failure.errMessage}',
        _tag,
      ),
      (_) => AppLogger.success('Push device unregistered', _tag),
    );
  }

  static void reset() => _registeredToken = null;
}
