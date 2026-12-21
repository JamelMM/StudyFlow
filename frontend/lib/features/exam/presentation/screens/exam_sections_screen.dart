import 'package:flutter/material.dart';
import 'package:frontend/features/exam/presentation/widgets/practice_exam_title.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/controllers/exam_sections_controller.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/features/exam/application/providers/exam_sections_stream_provider.dart';
import 'package:frontend/features/exam/presentation/screens/edit_exam_section.dart';
import 'package:frontend/features/exam/presentation/screens/exam_section_detail_screen.dart';
import 'package:frontend/features/exam/presentation/screens/new_exam_section.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/l10n/app_localizations.dart';

class ExamSectionsScreen extends ConsumerStatefulWidget {
  const ExamSectionsScreen({super.key});

  @override
  ConsumerState<ExamSectionsScreen> createState() => _ExamSectionsScreenState();
}

class _ExamSectionsScreenState extends ConsumerState<ExamSectionsScreen> {
  void _openAddExamSectionOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => NewExamSection(onAddExamSection: _addExamSection),
    );
  }

  void _openEditExamSectionOverlay(ExamSection examSection) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => EditExamSection(
        examSection: examSection,
        onUpdateExamSection: (name) {
          return _updateExamSection(examSection: examSection, name: name);
        },
      ),
    );
  }

  Future<bool> _addExamSection(String name) async {
    try {
      await ref.read(examSectionsControllerProvider).addExamSection(name);

      if (!mounted) {
        return false;
      }

      _showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).examSectionSuccessfullyCreated,
        ),
      );
      return true;
    } catch (_) {
      if (!mounted) {
        return false;
      }

      _showSnackBar(
        appErrorSnackBar(
          AppLocalizations.of(context).couldNotCreateExamSection,
        ),
      );
      return false;
    }
  }

  Future<bool> _updateExamSection({
    required ExamSection examSection,
    required String name,
  }) async {
    try {
      await ref
          .read(examSectionsControllerProvider)
          .updateExamSection(id: examSection.id, name: name);

      if (!mounted) {
        return false;
      }

      _showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).examSectionSuccessfullyUpdated,
        ),
      );
      return true;
    } catch (_) {
      if (!mounted) {
        return false;
      }

      _showSnackBar(
        appErrorSnackBar(
          AppLocalizations.of(context).couldNotUpdateExamSection,
        ),
      );
      return false;
    }
  }

  Future<void> _removeExamSection(ExamSection examSection) async {
    try {
      await ref
          .read(examSectionsControllerProvider)
          .removeExamSection(examSection.id);

      if (!mounted) {
        return;
      }

      _showSnackBar(
        appDeleteSnackBar(AppLocalizations.of(context).examSectionDeleted),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }

      _showSnackBar(
        appErrorSnackBar(
          AppLocalizations.of(context).couldNotDeleteExamSection,
        ),
      );
    }
  }

  Future<bool> _confirmRemoveExamSection(ExamSection examSection) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context).deleteExamSection),
          content: Text(
            AppLocalizations.of(
              context,
            ).deleteNamedExamSection(examSection.name),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(AppLocalizations.of(context).cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(AppLocalizations.of(context).delete),
            ),
          ],
        );
      },
    );

    return shouldDelete == true;
  }

  void _showSnackBar(SnackBar snackBar) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    final examSectionsAsync = ref.watch(examSectionsStreamProvider);

    final mainContent = examSectionsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Text(AppLocalizations.of(context).couldNotLoadExamSections),
      ),
      data: (examSections) {
        if (examSections.isEmpty) {
          return EmptyStateMessage(
            icon: Icons.fact_check_outlined,
            title: AppLocalizations.of(context).noExamSectionsYet,
            message: AppLocalizations.of(
              context,
            ).createASectionSuchAsAp1Ap2OrWiso,
            buttonText: AppLocalizations.of(context).addExamSection,
            onPressed: _openAddExamSectionOverlay,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = ResponsiveBreakpoints.gridColumns(
              constraints.maxWidth,
            );

            return GridView.builder(
              padding: EdgeInsets.zero,
              itemCount: examSections.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisExtent: 88,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final examSection = examSections[index];

                return Card(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ExamSectionDetailScreen(examSection: examSection),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.fact_check_outlined),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              PracticeExamTitle.sectionLabel(examSection.name),
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == 'edit') {
                                _openEditExamSectionOverlay(examSection);
                              }

                              if (value == 'delete') {
                                final shouldDelete =
                                    await _confirmRemoveExamSection(
                                      examSection,
                                    );

                                if (shouldDelete) {
                                  await _removeExamSection(examSection);
                                }
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'edit',
                                child: Text(AppLocalizations.of(context).edit),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text(
                                  AppLocalizations.of(context).delete,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).examMode),
        actions: [
          IconButton(
            tooltip: AppLocalizations.of(context).addExamSection,
            onPressed: _openAddExamSectionOverlay,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ResponsiveContent(
        maxWidth: 1100,
        padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
        child: Column(
          children: [
            Center(
              child: Text(
                AppLocalizations.of(context).examSectionsMessage,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(child: mainContent),
          ],
        ),
      ),
    );
  }
}
