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
import 'package:flutter/services.dart';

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

  Future<void> _importPack(String assetPath, {bool needsFiae = false}) async {
    if (_isImporting) return;
    setState(() => _isImporting = true);

    try {
      final jsonText = await rootBundle.loadString(assetPath);
      if (!mounted) return;
      await _importJsonText(jsonText, needsFiae: needsFiae, clearEditor: false);
    } catch (error) {
      if (!mounted) return;
      setState(() => _isImporting = false);
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          appErrorSnackBar(
            l10n.couldNotImportSeedDetails(_errorMessage(error)),
          ),
        );
    }
  }

  Future<void> _importJsonText(
    String jsonText, {
    bool needsFiae = false,
    bool clearEditor = true,
  }) async {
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

      if (clearEditor) _jsonController.clear();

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
      final missingStudyTopic = switch (issue.problem) {
        SeedInputProblem.unknownExamSubject ||
        SeedInputProblem.unknownExamTopic ||
        SeedInputProblem.unknownExamSubtopic => true,
        _ => false,
      };
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          appErrorSnackBar(
            needsFiae && missingStudyTopic
                ? l10n.importFiaeRequired
                : seedInputIssueMessage(l10n, issue),
          ),
        );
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

  /// Keeps wrapped labels away from the button edges on narrow screens.
  Widget _packLabel(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(text),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.importStudyMaterial)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = ResponsiveBreakpoints.isTabletOrWider(
              constraints.maxWidth,
            );
            final packs = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton.icon(
                  onPressed: _isImporting
                      ? null
                      : () => _importPack('assets/content/starter_seed.json'),
                  icon: const Icon(Icons.library_books_outlined),
                  label: _packLabel(l10n.importStarterContent),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _isImporting
                      ? null
                      : () => _importPack(
                          'assets/content/wiso_seed.json',
                          needsFiae: true,
                        ),
                  icon: const Icon(Icons.assignment_outlined),
                  label: _packLabel(l10n.importWisoExams),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _isImporting
                      ? null
                      : () => _importPack(
                          'assets/content/ap2_seed.json',
                          needsFiae: true,
                        ),
                  icon: const Icon(Icons.assignment_outlined),
                  label: _packLabel(l10n.importAp2Exams),
                ),
              ],
            );
            final manualImport = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: isWide ? 380 : 230,
                  child: TextField(
                    controller: _jsonController,
                    enabled: !_isImporting,
                    expands: true,
                    maxLines: null,
                    minLines: null,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: l10n.jsonSeed,
                      alignLabelWithHint: true,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilledButton(
                      onPressed: _isImporting ? null : _importSeed,
                      child: Text(l10n.importJsonSeed),
                    ),
                    OutlinedButton.icon(
                      onPressed: _isImporting ? null : _importSeedFromFile,
                      icon: const Icon(Icons.file_open),
                      label: Text(l10n.importJsonFile),
                    ),
                  ],
                ),
              ],
            );

            return SingleChildScrollView(
              child: ResponsiveContent(
                maxWidth: 1100,
                padding: EdgeInsets.all(
                  ResponsiveBreakpoints.horizontalPadding(constraints.maxWidth),
                ),
                child: Column(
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
                            ? l10n.preparingImport
                            : _progressMessage(context, _progress!),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (isWide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: manualImport),
                          const SizedBox(width: 24),
                          SizedBox(width: 300, child: packs),
                        ],
                      )
                    else ...[
                      packs,
                      const SizedBox(height: 24),
                      manualImport,
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
