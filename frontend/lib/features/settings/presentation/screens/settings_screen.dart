import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selectedLocale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              l10n.language,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          _LanguageTile(
            title: l10n.systemLanguage,
            selected: selectedLocale == null,
            onTap: () => ref.read(localeProvider.notifier).setLocale(null),
          ),
          _LanguageTile(
            title: l10n.english,
            selected: selectedLocale?.languageCode == 'en',
            onTap: () =>
                ref.read(localeProvider.notifier).setLocale(const Locale('en')),
          ),
          _LanguageTile(
            title: l10n.german,
            selected: selectedLocale?.languageCode == 'de',
            onTap: () =>
                ref.read(localeProvider.notifier).setLocale(const Locale('de')),
          ),
          _LanguageTile(
            title: l10n.spanish,
            selected: selectedLocale?.languageCode == 'es',
            onTap: () =>
                ref.read(localeProvider.notifier).setLocale(const Locale('es')),
          ),
        ],
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.language),
      title: Text(title),
      trailing: selected ? const Icon(Icons.check) : null,
      selected: selected,
      onTap: onTap,
    );
  }
}
