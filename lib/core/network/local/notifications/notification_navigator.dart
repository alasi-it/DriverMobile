import 'package:isnad_worker/core/utils/logger/logger.dart';
import 'package:isnad_worker/features/notification/data/models/notification_model.dart';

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
    if (_redirectedToLogin) {
      AppLogger.warning(
        '_navigate → still not logged in after login redirect, dropping notification',
        _tag,
      );
      _redirectedToLogin = false;
      return;

      // AppLogger.warning(
      //   '_navigate → not logged in, saving as pending and redirecting to login',
      //   _tag,
      // );
      // _pendingData = data;
      // _isHomeReady = false;
      // _redirectedToLogin = true;
      // AppNavigator.remove(const LoginPhoneScreen());
      // return;
    }
    _redirectedToLogin = false;

    final String? module = data['module']?.toString();
    final String? referenceId = (data['referenceId'] ?? data['requestId'])
        ?.toString();
    AppLogger.debug(
      '_navigate → logged in, module: "$module", referenceId: "$referenceId"',
      _tag,
    );

    // final screen = _screenFor(module: module, referenceId: referenceId);
    // if (screen == null) {
    //   AppLogger.success('_navigate → opening NotificationScreen', _tag);
    // }
    // AppNavigator.push(screen ?? const NotificationScreen());
  }

  static void openNotification(NotificationModel notification) {
    // final screen = _screenFor(
    //   module: notification.module,
    //   referenceId: notification.referenceId ?? notification.data.requestId,
    // );
    // if (screen != null) AppNavigator.push(screen);
  }

  // static Widget? _screenFor({String? module, String? referenceId}) {
  //   if (referenceId == null || referenceId.isEmpty) return null;

  //   return switch (NotificationModuleEnum.fromValue(module)) {
  //     NotificationModuleEnum.sponsorshipTransfer =>
  //       SponsorshipTransferRequestDetailsScreen(requestId: referenceId),
  //     NotificationModuleEnum.laborLeasing => LaberLeasingRequestDetailsScreen(
  //       requestId: referenceId,
  //     ),
  //     NotificationModuleEnum.recruitment => RecruitmentRequestDetailsScreen(
  //       requestId: referenceId,
  //     ),
  //     null => null,
  //   };
  // }
}
