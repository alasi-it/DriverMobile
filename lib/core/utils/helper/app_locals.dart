import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../network/local/cache/cache_helper.dart';
import '../../routing/app_navigator.dart';

class AppLocales {
  static int? currentLang;

  /// Must run before [EasyLocalization.ensureInitialized].
  static Future<void> init() async {
    // easy_localization ignores `startLocale` whenever its own 'locale' key
    // exists (left over from builds with saveLocale enabled), so drop it to
    // keep 'lang' the single source of truth.
    await CacheHelper.remove('locale');

    final cachedLang = CacheHelper.get('lang') as String?;
    final index = cachedLang != null
        ? supportedLocalesCodes.indexOf(cachedLang)
        : -1;

    // First launch: follow device language (ar/en), otherwise default to Arabic.
    currentLang = index >= 0 ? index : _deviceLangIndex();
    _savedLocale = supportedLocales[currentLang!];

    if (index < 0) {
      await CacheHelper.save('lang', supportedLocalesCodes[currentLang!]);
    }
  }

  static int _deviceLangIndex() {
    final deviceCode =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    final index = supportedLocalesCodes.indexOf(deviceCode);
    return index >= 0 ? index : 0;
  }

  static const supportedLocales = [Locale('ar', 'EG'), Locale('en', 'US')];

  static List<String> get supportedLocalesNames => [
    'app.language_arabic_full'.tr(),
    'app.language_english'.tr(),
  ];

  static const supportedLocalesCodes = ['ar', 'en'];

  static Locale _savedLocale = supportedLocales.first;

  /// Locale actually shown in the UI. Falls back to the saved locale before
  /// the widget tree is mounted.
  static Locale get currentLocale {
    final context = AppNavigator.key.currentContext;
    final locale = context != null
        ? EasyLocalization.of(context)?.locale
        : null;
    return locale ?? _savedLocale;
  }

  static String get activeLanguageCode => currentLocale.languageCode;

  static String get acceptLanguageHeader {
    final code = currentLocale.languageCode;
    final country = currentLocale.countryCode;
    if (country == null || country.isEmpty) return code;
    return '$code-$country';
  }

  static Future<void> setDeviceLocale(int index) async {
    if (index < 0 || index >= supportedLocales.length) return;

    await CacheHelper.save('lang', supportedLocalesCodes[index]);

    currentLang = index;
    _savedLocale = supportedLocales[index];

    await EasyLocalization.of(
      AppNavigator.context,
    )!.setLocale(supportedLocales[index]);
  }
}
