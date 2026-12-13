import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/exam/application/providers/weakness_overview_provider.dart';
import 'package:frontend/features/exam/application/services/weakness_report.dart';
import 'package:frontend/features/exam/application/use_cases/weakness_overview.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/study_content/presentation/screens/subtopic_detail_screen.dart';
import 'package:frontend/features/study_content/presentation/screens/topic_detail_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

class WeakTopicsScreen extends ConsumerWidget {
  const WeakTopicsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overviewAsync = ref.watch(weaknessOverviewProvider);

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).weakTopics)),
      body: ResponsiveContent(
        maxWidth: 1000,
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        child: overviewAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => const _ErrorState(),
          data: (overview) => _WeaknessContent(overview: overview),
        ),
      ),
    );
  }
}

class _WeaknessContent extends StatelessWidget {
  const _WeaknessContent({required this.overview});

  final WeaknessOverview overview;

  @override
  Widget build(BuildContext context) {
    final report = overview.report;
    final weak = _performancesFor(LearningStatus.weak);
    final progressing = _performancesFor(LearningStatus.progressing);
    final insufficient = _performancesFor(LearningStatus.insufficientData);
    final masteredCount = report.topics
        .where((item) => item.status == LearningStatus.mastered)
        .length;

    if (report.topics.isEmpty) {
      return _EmptyState(
        title: AppLocalizations.of(context).noExamResultsYet,
        message: AppLocalizations.of(
          context,
        ).completeAPracticeExamToStartIdentifyingTopicsThatNeedMoreWork,
      );
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Text(
          AppLocalizations.of(context).performanceOverview,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          AppLocalizations.of(
            context,
          ).resultsAreGroupedByTheSubtopicAssignedToEachExamQuestion,
        ),
        const SizedBox(height: 20),
        _SummaryGrid(
          weakCount: weak.length,
          progressingCount: progressing.length,
          masteredCount: masteredCount,
        ),
        if (weak.isEmpty && progressing.isEmpty) ...[
          const SizedBox(height: 28),
          _EmptyState(
            title: AppLocalizations.of(context).noWeakTopicsDetected,
            message: AppLocalizations.of(
              context,
            ).thereIsNotEnoughEvidenceOfAWeakAreaYetCompleteMoreExamsToKeepTheReportUseful,
          ),
        ],
        if (weak.isNotEmpty) ...[
          const SizedBox(height: 28),
          _PerformanceSection(
            title: AppLocalizations.of(context).needsAttention,
            description: AppLocalizations.of(context).lowAccuracy,
            performances: weak,
            overview: overview,
          ),
        ],
        if (progressing.isNotEmpty) ...[
          const SizedBox(height: 28),
          _PerformanceSection(
            title: AppLocalizations.of(context).stillLearning,
            description: AppLocalizations.of(context).between50And80Accuracy,
            performances: progressing,
            overview: overview,
          ),
        ],
        if (insufficient.isNotEmpty) ...[
          const SizedBox(height: 28),
          _PerformanceSection(
            title: AppLocalizations.of(context).needsMoreData,
            description: AppLocalizations.of(
              context,
            ).fewerThan3ClassifiedAnswers,
            performances: insufficient,
            overview: overview,
          ),
        ],
        if (report.unclassifiedAnswersCount > 0) ...[
          const SizedBox(height: 24),
          Text(
            AppLocalizations.of(
              context,
            ).unclassifiedAnswers(report.unclassifiedAnswersCount),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }

  List<TopicPerformance> _performancesFor(LearningStatus status) {
    final items = overview.report.topics
        .where((item) => item.status == status)
        .toList();

    items.sort((a, b) => a.accuracy.compareTo(b.accuracy));
    return items;
  }
}

class _SummaryGrid extends StatelessWidget {
  const _SummaryGrid({
    required this.weakCount,
    required this.progressingCount,
    required this.masteredCount,
  });

  final int weakCount;
  final int progressingCount;
  final int masteredCount;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 3 : 1;
        final width = (constraints.maxWidth - (columns - 1) * 12) / columns;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(
              width: width,
              child: _SummaryCard(
                icon: Icons.priority_high,
                label: AppLocalizations.of(context).needAttention,
                value: weakCount,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            SizedBox(
              width: width,
              child: _SummaryCard(
                icon: Icons.trending_up,
                label: AppLocalizations.of(context).stillLearning,
                value: progressingCount,
                color: const Color(0xFF9A6700),
              ),
            ),
            SizedBox(
              width: width,
              child: _SummaryCard(
                icon: Icons.check_circle_outline,
                label: AppLocalizations.of(context).mastered,
                value: masteredCount,
                color: const Color(0xFF2F855A),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 12),
            Expanded(child: Text(label)),
            Text(
              '$value',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PerformanceSection extends StatelessWidget {
  const _PerformanceSection({
    required this.title,
    required this.description,
    required this.performances,
    required this.overview,
  });

  final String title;
  final String description;
  final List<TopicPerformance> performances;
  final WeaknessOverview overview;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(description, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 700 ? 2 : 1;
            final width = (constraints.maxWidth - (columns - 1) * 12) / columns;

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final performance in performances)
                  SizedBox(
                    width: width,
                    child: _TopicPerformanceCard(
                      performance: performance,
                      overview: overview,
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _TopicPerformanceCard extends StatelessWidget {
  const _TopicPerformanceCard({
    required this.performance,
    required this.overview,
  });

  final TopicPerformance performance;
  final WeaknessOverview overview;

  @override
  Widget build(BuildContext context) {
    final topic = overview.topicById(performance.topicId);
    final subtopicPerformances =
        overview.report.subtopics
            .where((item) => item.topicId == performance.topicId)
            .toList()
          ..sort((a, b) => a.accuracy.compareTo(b.accuracy));

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ListTile(
            onTap: topic == null ? null : () => _openTopic(context, topic),
            leading: const Icon(Icons.account_tree_outlined),
            title: Text(
              topic?.name ?? AppLocalizations.of(context).unknownTopic,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              AppLocalizations.of(context).correctOutOfTotal(
                performance.correctAnswersCount,
                performance.totalAnswers,
              ),
            ),
            trailing: _AccuracyBadge(performance: performance),
          ),
          if (subtopicPerformances.isNotEmpty) const Divider(height: 1),
          for (final subtopicPerformance in subtopicPerformances)
            _SubtopicRow(
              subtopic: overview.subtopicById(subtopicPerformance.subtopicId),
              performance: subtopicPerformance,
            ),
        ],
      ),
    );
  }

  void _openTopic(BuildContext context, Topic topic) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TopicDetailScreen(topic: topic)),
    );
  }
}

class _SubtopicRow extends StatelessWidget {
  const _SubtopicRow({required this.subtopic, required this.performance});

  final Subtopic? subtopic;
  final SubtopicPerformance performance;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      onTap: subtopic == null ? null : () => _openSubtopic(context, subtopic!),
      title: Text(
        subtopic?.name ?? AppLocalizations.of(context).unknownSubtopic,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        AppLocalizations.of(context).accuracyAndAnswers(
          performance.accuracyPercentage.round(),
          performance.totalAnswers,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
    );
  }

  void _openSubtopic(BuildContext context, Subtopic value) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SubtopicDetailScreen(subtopic: value),
      ),
    );
  }
}

class _AccuracyBadge extends StatelessWidget {
  const _AccuracyBadge({required this.performance});

  final TopicPerformance performance;

  @override
  Widget build(BuildContext context) {
    final color = switch (performance.status) {
      LearningStatus.weak => Theme.of(context).colorScheme.error,
      LearningStatus.progressing => const Color(0xFF9A6700),
      LearningStatus.mastered => const Color(0xFF2F855A),
      LearningStatus.insufficientData => Theme.of(
        context,
      ).colorScheme.onSurfaceVariant,
    };

    return Text(
      '${performance.accuracyPercentage.round()}%',
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: color,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.insights_outlined,
              size: 72,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState();

  @override
  Widget build(BuildContext context) {
    return _EmptyState(
      title: AppLocalizations.of(context).couldNotLoadWeakTopics,
      message: AppLocalizations.of(
        context,
      ).theSavedExamResultsCouldNotBeEvaluated,
    );
  }
}
