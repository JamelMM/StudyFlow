import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden at startup.');
});

final localeProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale?> {
  static const _localeKey = 'selected_locale';

  @override
  Locale? build() {
    final languageCode = ref
        .watch(sharedPreferencesProvider)
        .getString(_localeKey);

    return languageCode == null ? null : Locale(languageCode);
  }

  Future<void> setLocale(Locale? locale) async {
    state = locale;
    final preferences = ref.read(sharedPreferencesProvider);

    if (locale == null) {
      await preferences.remove(_localeKey);
      return;
    }

    await preferences.setString(_localeKey, locale.languageCode);
  }
}
