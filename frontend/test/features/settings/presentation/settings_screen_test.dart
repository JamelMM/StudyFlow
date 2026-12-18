import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:frontend/features/settings/application/providers/theme_mode_provider.dart';
import 'package:frontend/features/settings/presentation/screens/settings_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('changes appearance and language from the settings list', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1600, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Consumer(
          builder: (context, ref, child) => MaterialApp(
            locale: ref.watch(localeProvider) ?? const Locale('en'),
            themeMode: ref.watch(themeModeProvider),
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const SettingsScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), ThemeMode.system);
    final tiles = find.byType(ListTile);
    final top = tester.getRect(tiles.first);
    final bottom = tester.getRect(tiles.last);
    final toolbarBottom = tester.getBottomLeft(find.byType(AppBar)).dy;
    expect(top.center.dx, closeTo(800, 1));
    expect(
      (top.top + bottom.bottom) / 2,
      inInclusiveRange(
        toolbarBottom + (900 - toolbarBottom) * 0.25,
        toolbarBottom + (900 - toolbarBottom) * 0.38,
      ),
    );

    tester.view.physicalSize = const Size(390, 600);
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(tiles.first).dy -
          tester.getBottomLeft(find.byType(AppBar)).dy,
      closeTo(12, 1),
    );

    await tester.tap(find.text('Appearance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark mode'));
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), ThemeMode.dark);
    expect(
      Theme.of(tester.element(find.byType(SettingsScreen))).brightness,
      Brightness.dark,
    );

    final restored = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(restored.dispose);
    expect(restored.read(themeModeProvider), ThemeMode.dark);

    await tester.tap(find.text('Appearance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Light mode'));
    await tester.pumpAndSettle();
    expect(container.read(themeModeProvider), ThemeMode.light);

    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    final l10n = AppLocalizations.of(
      tester.element(find.byType(SettingsScreen)),
    );
    await tester.tap(find.text(l10n.spanish));
    await tester.pumpAndSettle();
    expect(find.text('Ajustes'), findsOneWidget);
    expect(find.text('Modo claro'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
