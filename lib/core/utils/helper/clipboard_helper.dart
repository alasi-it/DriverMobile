import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:isnad_worker/core/utils/helper/app_toast.dart';

class ClipboardHelper {
  /// Copies [text] to the clipboard and shows a "Copied" toast.
  ///
  /// Empty values and the `-` placeholder are ignored.
  /// Returns `true` if something was copied.
  static Future<bool> copy(String? text, {bool showToast = true}) async {
    final value = text?.trim() ?? '';
    if (value.isEmpty || value == '-') return false;

    await Clipboard.setData(ClipboardData(text: value));
    if (showToast) AppToast.success('core.copied'.tr());
    return true;
  }
}
