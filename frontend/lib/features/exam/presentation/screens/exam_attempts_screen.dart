import 'package:flutter/material.dart';
import 'package:frontend/features/exam/presentation/widgets/practice_exam_title.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/exam/application/providers/exam_section_attempts_provider.dart';
import 'package:frontend/features/exam/application/use_cases/practice_exam_attempt_summary.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/l10n/app_localizations.dart';

class ExamAttemptsScreen extends ConsumerWidget {
  const ExamAttemptsScreen({super.key, required ExamSection this.examSection});

  const ExamAttemptsScreen.all({super.key}) : examSection = null;

  final ExamSection? examSection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final section = examSection;
    final attemptsAsync = ref.watch(
      section == null
          ? allExamAttemptsProvider
          : examSectionAttemptsProvider(section.id),
    );

    final content = ResponsiveContent(
      maxWidth: 1100,
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: attemptsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Text(AppLocalizations.of(context).couldNotLoadTheExamHistory),
        ),
        data: (summaries) {
          if (summaries.isEmpty) {
            return const _EmptyHistory();
          }

          return ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: summaries.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) =>
                _AttemptCard(summary: summaries[index]),
          );
        },
      ),
    );
    return section == null
        ? Scaffold(
            appBar: AppBar(
              title: Text(AppLocalizations.of(context).examHistory),
            ),
            body: content,
          )
        : content;
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.history,
              size: 88,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              AppLocalizations.of(context).noAttemptsYet,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context).completedExamAttemptsWillAppearHere,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _AttemptCard extends StatelessWidget {
  const _AttemptCard({required this.summary});

  final PracticeExamAttemptSummary summary;

  @override
  Widget build(BuildContext context) {
    final attempt = summary.attempt;
    final percentage = attempt.percentage.round();
    final hasPassed = percentage >= summary.practiceExam.passingPercentage;
    final resultColor = hasPassed
        ? const Color(0xFF2F855A)
        : const Color(0xFFB91C1C);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: resultColor.withValues(alpha: 0.12),
              foregroundColor: resultColor,
              child: Icon(hasPassed ? Icons.check : Icons.close),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PracticeExamTitle(
                    summary.practiceExam.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(_formatDateTime(context, attempt.completedAt)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '$percentage%',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: resultColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${attempt.correctAnswersCount}/${attempt.totalQuestions}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateTime(BuildContext context, DateTime value) {
    final local = value.toLocal();
    final formatting = MaterialLocalizations.of(context);
    final date = formatting.formatShortDate(local);
    final time = formatting.formatTimeOfDay(
      TimeOfDay.fromDateTime(local),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    return '$date · $time';
  }
}
