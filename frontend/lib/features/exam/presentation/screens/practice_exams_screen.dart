import 'package:frontend/core/widgets/assessment_issue_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/controllers/practice_exams_controller.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';
import 'package:frontend/features/exam/application/providers/practice_exams_stream_provider.dart';
import 'package:frontend/features/exam/application/providers/validate_practice_exam_can_start_provider.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exam_form.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exam_play_screen.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exam_questions_screen.dart';
import 'package:frontend/features/exam/presentation/widgets/practice_exam_title.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/l10n/app_localizations.dart';

class PracticeExamsScreen extends ConsumerStatefulWidget {
  const PracticeExamsScreen({
    super.key,
    required this.examSection,
    required this.onAddExamPressed,
  });

  final ExamSection examSection;
  final VoidCallback onAddExamPressed;

  @override
  ConsumerState<PracticeExamsScreen> createState() =>
      _PracticeExamsScreenState();
}

class _PracticeExamsScreenState extends ConsumerState<PracticeExamsScreen> {
  Future<void> _startPracticeExam(PracticeExam practiceExam) async {
    try {
      final validatePracticeExamCanStart = ref.read(
        validatePracticeExamCanStartProvider,
      );
      final errorMessage = await validatePracticeExamCanStart(practiceExam.id);

      if (!mounted) {
        return;
      }

      if (errorMessage != null) {
        _showSnackBar(
          appErrorSnackBar(
            assessmentIssueMessage(AppLocalizations.of(context), errorMessage),
          ),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              PracticeExamPlayScreen(practiceExam: practiceExam),
        ),
      );
    } catch (_) {
      if (mounted) {
        _showSnackBar(
          appErrorSnackBar(AppLocalizations.of(context).couldNotStartExam),
        );
      }
    }
  }

  void _openEditOverlay(PracticeExam practiceExam) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => PracticeExamForm(
        practiceExam: practiceExam,
        onSubmit: (name, passingPercentage, durationMinutes) {
          return _updatePracticeExam(
            practiceExam: practiceExam,
            name: name,
            passingPercentage: passingPercentage,
            durationMinutes: durationMinutes,
          );
        },
      ),
    );
  }

  Future<bool> _updatePracticeExam({
    required PracticeExam practiceExam,
    required String name,
    required int passingPercentage,
    required int? durationMinutes,
  }) async {
    try {
      await ref
          .read(practiceExamsControllerProvider(widget.examSection.id))
          .updatePracticeExam(
            id: practiceExam.id,
            name: name,
            passingPercentage: passingPercentage,
            durationMinutes: durationMinutes,
          );

      if (!mounted) {
        return false;
      }

      _showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).practiceExamSuccessfullyUpdated,
        ),
      );

      return true;
    } catch (_) {
      if (mounted) {
        _showSnackBar(
          appErrorSnackBar(
            AppLocalizations.of(context).couldNotUpdatePracticeExam,
          ),
        );
      }

      return false;
    }
  }

  void _showSnackBar(SnackBar snackBar) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(snackBar);
  }

  Future<void> _confirmRemovePracticeExam(PracticeExam practiceExam) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).deletePracticeExam),
        content: Text(
          AppLocalizations.of(
            context,
          ).deleteNamedPracticeExam(practiceExam.name),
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
      ),
    );

    if (shouldDelete != true) {
      return;
    }

    try {
      await ref
          .read(practiceExamsControllerProvider(widget.examSection.id))
          .removePracticeExam(practiceExam.id);

      if (mounted) {
        _showSnackBar(
          appDeleteSnackBar(AppLocalizations.of(context).practiceExamDeleted),
        );
      }
    } catch (_) {
      if (mounted) {
        _showSnackBar(
          appErrorSnackBar(
            AppLocalizations.of(context).couldNotDeletePracticeExam,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final practiceExamsAsync = ref.watch(
      practiceExamsStreamProvider(widget.examSection.id),
    );

    final mainContent = practiceExamsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Text(AppLocalizations.of(context).couldNotLoadPracticeExams),
      ),
      data: (practiceExams) {
        if (practiceExams.isEmpty) {
          return EmptyStateMessage(
            icon: Icons.assignment_outlined,
            title: AppLocalizations.of(context).noPracticeExamsYet,
            message: AppLocalizations.of(
              context,
            ).createAPracticeExamForThisSection,
            buttonText: AppLocalizations.of(context).addPracticeExam,
            onPressed: widget.onAddExamPressed,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final columns = ResponsiveBreakpoints.gridColumns(
              constraints.maxWidth,
            );
            final compact = constraints.maxWidth / columns < 340;

            return GridView.builder(
              padding: EdgeInsets.zero,
              itemCount: practiceExams.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisExtent: 120,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final practiceExam = practiceExams[index];

                final durationText = practiceExam.durationMinutes == null
                    ? AppLocalizations.of(context).noTimeLimit
                    : AppLocalizations.of(
                        context,
                      ).durationMinutes(practiceExam.durationMinutes!);

                return Card(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PracticeExamQuestionsScreen(
                            practiceExam: practiceExam,
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.all(compact ? 8 : 16),
                      child: Row(
                        children: [
                          if (!compact) ...[
                            const Icon(Icons.assignment_outlined),
                            const SizedBox(width: 12),
                          ],
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                PracticeExamTitle(practiceExam.name),
                                const SizedBox(height: 6),
                                Text(
                                  AppLocalizations.of(
                                    context,
                                  ).passingAndDuration(
                                    practiceExam.passingPercentage,
                                    durationText,
                                  ),
                                  style: Theme.of(context).textTheme.bodySmall,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: AppLocalizations.of(
                              context,
                            ).startPracticeExam,
                            onPressed: () => _startPracticeExam(practiceExam),
                            icon: const Icon(Icons.play_arrow),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                _openEditOverlay(practiceExam);
                              }

                              if (value == 'delete') {
                                _confirmRemovePracticeExam(practiceExam);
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

    return ResponsiveContent(
      maxWidth: 1100,
      padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
      child: Column(
        children: [
          Center(
            child: Text(
              AppLocalizations.of(context).practiceExams,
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
    );
  }
}
