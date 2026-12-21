import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/markdown_tables.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/seed_export/application/export_study_seed_provider.dart';
import 'package:frontend/features/seed_import/application/seed_input_issue.dart';
import 'package:frontend/features/seed_import/presentation/seed_input_issue_message.dart';
import 'package:frontend/features/settings/application/providers/clear_study_content_provider.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:frontend/features/settings/application/providers/theme_mode_provider.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  var _exporting = false;
  var _deleting = false;

  Future<void> _exportContent() async {
    if (_exporting || _deleting) return;
    setState(() => _exporting = true);
    try {
      final json = await ref.read(exportStudySeedProvider)();
      if (!mounted) return;
      final date = DateTime.now().toIso8601String().split('T').first;
      final location = await FilePicker.saveFile(
        fileName: 'studyflow-content-$date.json',
        bytes: utf8.encode(json),
        mimeType: 'application/json',
        dialogTitle: AppLocalizations.of(context).exportContent,
      );
      if (!mounted) return;
      if (kIsWeb || location != null) {
        _showMessage(AppLocalizations.of(context).exportContentReady);
      }
    } on SeedInputIssue catch (issue) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      _showMessage(
        l10n.couldNotExportContentDetails(seedInputIssueMessage(l10n, issue)),
      );
    } catch (error) {
      debugPrint('Could not export StudyFlow content: $error');
      if (mounted) {
        _showMessage(AppLocalizations.of(context).couldNotExportContent);
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openLegal(String title, String file) {
    final language = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context);
    final document = rootBundle.loadString('assets/legal/$language/$file.md');
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: ResponsiveContent(
            maxWidth: 760,
            child: FutureBuilder<String>(
              future: document,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text(l10n.couldNotLoadLegalDocument));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                return Markdown(
                  data: snapshot.data!,
                  selectable: true,
                  styleSheet: readableTablesStyleSheet,
                  padding: const EdgeInsets.all(20),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _deleteContent() async {
    if (_deleting || _exporting) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) {
        final colors = Theme.of(dialog).colorScheme;
        return AlertDialog(
          title: Text(l10n.deleteAllContent),
          content: Text(l10n.deleteAllContentConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: colors.error,
                foregroundColor: colors.onError,
              ),
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(l10n.delete),
            ),
          ],
        );
      },
    );
    if (!mounted || confirmed != true || _deleting || _exporting) return;

    setState(() => _deleting = true);
    try {
      await ref.read(clearStudyContentProvider)();
      if (mounted) _showMessage(l10n.allContentDeleted);
    } catch (error) {
      debugPrint('Could not clear StudyFlow content: $error');
      if (mounted) _showMessage(l10n.couldNotDeleteAllContent);
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDesktop = ResponsiveBreakpoints.isDesktopOrWider(
      MediaQuery.sizeOf(context).width,
    );
    final selectedLocale = ref.watch(localeProvider);
    final selectedTheme = ref.watch(themeModeProvider);
    final languages = <Locale?, String>{
      null: l10n.systemLanguage,
      const Locale('en'): l10n.english,
      const Locale('de'): l10n.german,
      const Locale('es'): l10n.spanish,
    };
    final themes = {
      ThemeMode.system: l10n.systemAppearance,
      ThemeMode.light: l10n.lightAppearance,
      ThemeMode.dark: l10n.darkAppearance,
    };

    return PopScope(
      canPop: !_deleting,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.settings)),
        body: ResponsiveContent(
          maxWidth: 640,
          child: Align(
            alignment: isDesktop
                ? const Alignment(0, -0.5)
                : Alignment.topCenter,
            child: ListView(
              shrinkWrap: isDesktop,
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(l10n.language),
                  subtitle: Text(
                    languages[selectedLocale] ?? l10n.systemLanguage,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showChoices(
                    context,
                    title: l10n.language,
                    options: languages,
                    selected: selectedLocale,
                    onSelected: ref.read(localeProvider.notifier).setLocale,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.brightness_6_outlined),
                  title: Text(l10n.appearance),
                  subtitle: Text(themes[selectedTheme]!),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showChoices(
                    context,
                    title: l10n.appearance,
                    options: themes,
                    selected: selectedTheme,
                    onSelected: ref
                        .read(themeModeProvider.notifier)
                        .setThemeMode,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _exporting
                      ? const SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.file_download_outlined),
                  title: Text(l10n.exportContent),
                  onTap: _exporting || _deleting ? null : _exportContent,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: _deleting
                      ? const SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(
                          Icons.delete_outline,
                          color: Theme.of(context).colorScheme.error,
                        ),
                  title: Text(l10n.deleteAllContent),
                  onTap: _deleting || _exporting ? null : _deleteContent,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.gavel_outlined),
                  title: Text(l10n.legalNotice),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _deleting
                      ? null
                      : () => _openLegal(l10n.legalNotice, 'impressum'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: Text(l10n.privacyNotice),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _deleting
                      ? null
                      : () => _openLegal(l10n.privacyNotice, 'privacy'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showChoices<T>(
    BuildContext context, {
    required String title,
    required Map<T, String> options,
    required T selected,
    required ValueChanged<T> onSelected,
  }) {
    showDialog<void>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(title),
        children: [
          for (final option in options.entries)
            ListTile(
              title: Text(option.value),
              trailing: option.key == selected ? const Icon(Icons.check) : null,
              selected: option.key == selected,
              onTap: () {
                Navigator.pop(context);
                onSelected(option.key);
              },
            ),
        ],
      ),
    );
  }
}
