import 'package:frontend/features/seed_import/application/seed_input_issue.dart';
import 'package:frontend/features/seed_import/presentation/seed_input_issue_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/seed_import/application/import_study_seed_provider.dart';
import 'package:frontend/features/seed_import/application/seed_import_progress.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'dart:convert';
import 'package:file_selector/file_selector.dart';
import 'package:frontend/l10n/app_localizations.dart';

class ImportSeedScreen extends ConsumerStatefulWidget {
  const ImportSeedScreen({super.key});

  @override
  ConsumerState<ImportSeedScreen> createState() {
    return _ImportSeedScreenState();
  }
}

class _ImportSeedScreenState extends ConsumerState<ImportSeedScreen> {
  final _jsonController = TextEditingController();

  bool _isImporting = false;
  SeedImportProgress? _progress;

  @override
  void dispose() {
    _jsonController.dispose();
    super.dispose();
  }

  Future<void> _importSeed() async {
    final jsonText = _jsonController.text.trim();

    if (jsonText.isEmpty) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        appInfoSnackBar(
          AppLocalizations.of(context).pasteAJsonSeedBeforeImporting,
        ),
      );

      return;
    }

    await _importJsonText(jsonText);
  }

  Future<void> _importJsonText(String jsonText) async {
    setState(() {
      _isImporting = true;
      _progress = SeedImportProgress(
        processedItems: 0,
        totalItems: 0,
        step: SeedImportStep.validating,
      );
    });

    try {
      final result = await ref
          .read(importStudySeedProvider)
          .call(
            jsonText,
            onProgress: (progress) {
              if (mounted) {
                setState(() {
                  _progress = progress;
                });
              }
            },
          );

      if (!mounted) {
        return;
      }

      _jsonController.clear();

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(
            context,
          ).importComplete(result.createdItems, result.skippedItems),
        ),
      );
    } on SeedInputIssue catch (issue) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(appErrorSnackBar(seedInputIssueMessage(l10n, issue)));
    } on FormatException {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          appErrorSnackBar(AppLocalizations.of(context).seedMalformedJson),
        );
    } on TypeError catch (error, stackTrace) {
      debugPrint('Invalid JSON field: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          appErrorSnackBar(AppLocalizations.of(context).seedInvalidField),
        );
    } catch (error, stackTrace) {
      debugPrint('Seed import failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        appErrorSnackBar(
          AppLocalizations.of(
            context,
          ).couldNotImportSeedDetails(_errorMessage(error)),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isImporting = false;
          _progress = null;
        });
      }
    }
  }

  String _errorMessage(Object error) {
    final message = error.toString();
    const prefixes = ['Exception: ', 'DbException: '];

    for (final prefix in prefixes) {
      if (message.startsWith(prefix)) {
        return message.substring(prefix.length);
      }
    }

    return message;
  }

  Future<void> _importSeedFromFile() async {
    const jsonTypeGroup = XTypeGroup(
      label: 'JSON',
      extensions: ['json'],
      mimeTypes: ['application/json'],
    );

    final selectedFile = await openFile(acceptedTypeGroups: [jsonTypeGroup]);

    if (!mounted || selectedFile == null) {
      return;
    }

    late final String jsonText;

    try {
      final bytes = await selectedFile.readAsBytes();
      jsonText = utf8.decode(bytes).trim();
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        appErrorSnackBar(AppLocalizations.of(context).couldNotReadSelectedFile),
      );

      return;
    }

    if (!mounted) {
      return;
    }

    if (jsonText.isEmpty) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        appInfoSnackBar(AppLocalizations.of(context).selectedJsonFileIsEmpty),
      );

      return;
    }

    await _importJsonText(jsonText);
  }

  String _progressMessage(BuildContext context, SeedImportProgress progress) {
    final l10n = AppLocalizations.of(context);
    final label = switch (progress.step) {
      SeedImportStep.validating => l10n.validatingSeed,
      SeedImportStep.subject => l10n.subject,
      SeedImportStep.topic => l10n.topic,
      SeedImportStep.subtopic => l10n.subtopic,
      SeedImportStep.studyNote => l10n.studyNote,
      SeedImportStep.flashcard => l10n.flashcard,
      SeedImportStep.quiz => l10n.quiz,
      SeedImportStep.quizQuestion => l10n.quizQuestion,
      SeedImportStep.quizAnswer => l10n.quizAnswer,
      SeedImportStep.examSection => l10n.examSection,
      SeedImportStep.examTip => l10n.examTip,
      SeedImportStep.practiceExam => l10n.practiceExam,
      SeedImportStep.practiceExamQuestion => l10n.practiceExamQuestion,
      SeedImportStep.practiceExamAnswer => l10n.practiceExamAnswer,
    };
    final name = progress.itemName;
    return l10n.importProgress(
      name == null ? label : l10n.importingNamedItem(label, name),
      progress.processedItems,
      progress.totalItems,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).importJsonSeed)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = ResponsiveBreakpoints.isTabletOrWider(
              constraints.maxWidth,
            );
            final jsonField = TextField(
              controller: _jsonController,
              expands: true,
              maxLines: null,
              minLines: null,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: AppLocalizations.of(context).jsonSeed,
                alignLabelWithHint: true,
              ),
            );
            final actions = Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_isImporting) ...[
                  LinearProgressIndicator(
                    value: _progress == null || _progress!.totalItems == 0
                        ? null
                        : _progress!.fraction,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _progress == null
                        ? AppLocalizations.of(context).preparingImport
                        : _progressMessage(context, _progress!),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                ],
                FilledButton(
                  onPressed: _isImporting ? null : _importSeed,
                  child: _isImporting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(AppLocalizations.of(context).importSeed),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _isImporting ? null : _importSeedFromFile,
                  icon: const Icon(Icons.file_open),
                  label: Text(AppLocalizations.of(context).importJsonFile),
                ),
              ],
            );

            return ResponsiveContent(
              maxWidth: 1100,
              padding: EdgeInsets.all(
                ResponsiveBreakpoints.horizontalPadding(constraints.maxWidth),
              ),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: jsonField),
                        const SizedBox(width: 24),
                        SizedBox(width: 280, child: Center(child: actions)),
                      ],
                    )
                  : Column(
                      children: [
                        SizedBox(
                          height: (constraints.maxHeight * 0.68).clamp(
                            280.0,
                            620.0,
                          ),
                          child: jsonField,
                        ),
                        const SizedBox(height: 24),
                        actions,
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}
