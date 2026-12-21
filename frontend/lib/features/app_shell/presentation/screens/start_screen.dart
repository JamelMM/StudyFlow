import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/app_shell/presentation/screens/mode_selection_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

class StartScreen extends ConsumerStatefulWidget {
  const StartScreen({super.key});

  @override
  ConsumerState<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends ConsumerState<StartScreen> {
  @override
  void initState() {
    super.initState();

    unawaited(_openHome());
  }

  Future<void> _openHome() async {
    await Future<void>.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ModeSelectionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final appBarTheme = Theme.of(context).appBarTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final logoBackgroundColor = isDarkMode
        ? Colors.transparent
        : colorScheme.primaryContainer;
    final logoColor = isDarkMode
        ? colorScheme.primary
        : appBarTheme.backgroundColor ?? colorScheme.onPrimaryContainer;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxHeight < 500;
          final minimumHeight = constraints.maxHeight > 32
              ? constraints.maxHeight - 32
              : 0.0;
          final minimumWidth = constraints.maxWidth > 32
              ? constraints.maxWidth - 32
              : 0.0;
          final logoSize = isCompact ? 96.0 : 140.0;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: minimumHeight,
                minWidth: minimumWidth,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.appName,
                      style: TextStyle(
                        fontSize: isCompact ? 34 : 48,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? logoColor : colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: isCompact ? 24 : 80),
                    Container(
                      width: logoSize,
                      height: logoSize,
                      decoration: BoxDecoration(
                        color: logoBackgroundColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.auto_stories,
                        size: isCompact ? 84 : 126,
                        color: logoColor,
                      ),
                    ),
                    SizedBox(height: isCompact ? 24 : 100),
                    Text(
                      l10n.tagline,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Inter',
                        color: isDarkMode ? logoColor : colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
