import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

final lightColorScheme =
    ColorScheme.fromSeed(seedColor: const Color(0xFF14213D)).copyWith(
      secondaryContainer: const Color(0xFFFFF3B0),
      onSecondaryContainer: const Color(0xFF14213D),
    );

const darkColorScheme = ColorScheme.dark(
  primary: Color(0xFF9DB4DC),
  onPrimary: Color(0xFF17181A),
  primaryContainer: Color(0xFF2A2E35),
  onPrimaryContainer: Color(0xFFE8E9EB),
  secondary: Color(0xFFB4BCCA),
  onSecondary: Color(0xFF17181A),
  secondaryContainer: Color(0xFF2C2923),
  onSecondaryContainer: Color(0xFFE8DDC7),
  surface: Color(0xFF212326),
  surfaceContainerLow: Color(0xFF212326),
  surfaceContainer: Color(0xFF26282C),
  surfaceContainerHigh: Color(0xFF2A2E35),
  onSurface: Color(0xFFE8E9EB),
  onSurfaceVariant: Color(0xFFA6ABB4),
  outlineVariant: Color(0xFF3A3D43),
  error: Color(0xFFD8A0A2),
);

final lightTheme = _withSymbolFallback(
  ThemeData().copyWith(
    colorScheme: lightColorScheme,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: lightColorScheme.onPrimaryContainer,
      foregroundColor: lightColorScheme.primaryContainer,
    ),
    iconTheme: IconThemeData(
      color: lightColorScheme.onPrimaryContainer,
      size: 30.0,
    ),
    cardTheme: CardThemeData(
      color: lightColorScheme.primaryContainer,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
    ),
    textTheme: ThemeData().textTheme.copyWith(
      titleLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: lightColorScheme.onSecondaryContainer,
        fontSize: 24,
      ),
      titleMedium: TextStyle(
        fontWeight: FontWeight.bold,
        color: lightColorScheme.onSecondaryContainer,
        fontSize: 22,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightColorScheme.onPrimaryContainer,
      selectedItemColor: lightColorScheme.primaryContainer,
      unselectedItemColor: lightColorScheme.primaryContainer.withValues(
        alpha: 0.6,
      ),
      selectedIconTheme: IconThemeData(
        color: lightColorScheme.primaryContainer,
        size: 28,
      ),
      unselectedIconTheme: IconThemeData(
        color: lightColorScheme.primaryContainer.withValues(alpha: 0.6),
        size: 24,
      ),
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
    ),
  ),
);

final darkTheme = _withSymbolFallback(
  ThemeData.dark().copyWith(
    colorScheme: darkColorScheme,
    scaffoldBackgroundColor: const Color(0xFF17181A),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF212326),
      foregroundColor: Color(0xFFE8E9EB),
    ),
    iconTheme: const IconThemeData(color: Color(0xFF9DB4DC), size: 30),
    cardTheme: const CardThemeData(
      color: Color(0xFF212326),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
    ),
    textTheme: ThemeData.dark().textTheme.copyWith(
      titleLarge: TextStyle(
        fontWeight: FontWeight.bold,
        color: darkColorScheme.onSurface,
        fontSize: 24,
      ),
      titleMedium: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Color(0xFFE5E7EB),
        fontSize: 22,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF212326),
      selectedItemColor: Color(0xFF9DB4DC),
      unselectedItemColor: Color(0xFFA6ABB4),
      selectedIconTheme: IconThemeData(color: Color(0xFF9DB4DC), size: 28),
      unselectedIconTheme: IconThemeData(color: Color(0xFFA6ABB4), size: 24),
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
    ),
  ),
);

/// Bundled font for symbols that Roboto, Inter and Source Sans 3 lack, such as
/// box drawing, logic operators and check marks. Without it, Flutter web
/// downloads Noto fallback fonts from Google's servers.
const symbolFallbackFontFamily = 'DejaVu Sans';

ThemeData _withSymbolFallback(ThemeData theme) {
  // Native platforms have their own symbol fonts. On Android versions without a
  // family named Roboto, this fallback would style all text with DejaVu Sans.
  if (!kIsWeb) return theme;

  // On Windows and Apple devices, Flutter's default family is a system font that
  // the web engine lacks. Roboto must come first or DejaVu Sans styles all text.
  const fallback = ['Roboto', symbolFallbackFontFamily];
  return theme.copyWith(
    textTheme: theme.textTheme.apply(fontFamilyFallback: fallback),
    primaryTextTheme: theme.primaryTextTheme.apply(
      fontFamilyFallback: fallback,
    ),
  );
}
