import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('uses the device language when no preference was saved', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);

    expect(container.read(localeProvider), isNull);
  });

  test('persists and restores the selected language', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );

    await container.read(localeProvider.notifier).setLocale(const Locale('es'));

    expect(container.read(localeProvider), const Locale('es'));
    container.dispose();

    final restoredContainer = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(restoredContainer.dispose);

    expect(restoredContainer.read(localeProvider), const Locale('es'));
  });
}
