import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/providers/all_study_notes_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/all_subtopics_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/study_notes_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/pending_study_review_provider.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/presentation/screens/note_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

class ReviewStudyNotesButton extends ConsumerWidget {
  const ReviewStudyNotesButton({super.key, required this.subtopicId});

  final String subtopicId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(studyNotesStreamProvider(subtopicId)).asData?.value;
    if (notes == null || notes.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: OutlinedButton.icon(
        icon: const Icon(Icons.description_outlined),
        label: Text(l10n.reviewStudyNotes),
        onPressed: () => _openNotes(context, l10n.reviewStudyNotes, notes),
      ),
    );
  }
}

class PendingStudyReviewSection extends ConsumerWidget {
  const PendingStudyReviewSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: RecommendedStudyNotes(
        subtopicIds: ref.watch(pendingStudyReviewProvider),
        showAsCards: true,
        onReviewed: (subtopicId) => unawaited(
          ref
              .read(pendingStudyReviewProvider.notifier)
              .markReviewed(subtopicId),
        ),
      ),
    );
  }
}

class RecommendedStudyNotes extends ConsumerWidget {
  const RecommendedStudyNotes({
    super.key,
    required this.subtopicIds,
    this.onReviewed,
    this.showAsCards = false,
  });

  final Set<String> subtopicIds;
  final ValueChanged<String>? onReviewed;
  final bool showAsCards;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (subtopicIds.isEmpty) return const SizedBox.shrink();

    final notes = ref.watch(allStudyNotesStreamProvider).asData?.value;
    if (notes == null) return const SizedBox.shrink();

    final notesBySubtopic = <String, List<StudyNote>>{};
    for (final note in notes) {
      if (subtopicIds.contains(note.subtopicId)) {
        notesBySubtopic.putIfAbsent(note.subtopicId, () => []).add(note);
      }
    }
    if (notesBySubtopic.isEmpty) return const SizedBox.shrink();

    final subtopics = ref.watch(allSubtopicsStreamProvider).asData?.value;
    if (subtopics == null) return const SizedBox.shrink();

    final recommendedSubtopics =
        subtopics
            .where((subtopic) => notesBySubtopic.containsKey(subtopic.id))
            .toList()
          ..sort(
            (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
          );
    if (recommendedSubtopics.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 560),
      child: Padding(
        padding: EdgeInsets.only(top: showAsCards ? 0 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.recommendedStudyNotes,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (showAsCards) const SizedBox(height: 10),
            ...recommendedSubtopics.map((subtopic) {
              final tile = ListTile(
                leading: const Icon(Icons.description_outlined),
                title: Text(subtopic.name),
                trailing: onReviewed == null
                    ? const Icon(Icons.chevron_right)
                    : IconButton(
                        icon: const Icon(Icons.check),
                        tooltip: l10n.markStudyNotesReviewed,
                        onPressed: () => onReviewed!(subtopic.id),
                      ),
                onTap: () => _openNotes(
                  context,
                  subtopic.name,
                  notesBySubtopic[subtopic.id]!,
                ),
              );
              return showAsCards
                  ? Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 3,
                      shadowColor: Colors.black26,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: tile,
                    )
                  : tile;
            }),
          ],
        ),
      ),
    );
  }
}

Future<void> _openNotes(
  BuildContext context,
  String title,
  List<StudyNote> notes,
) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => FractionallySizedBox(
      heightFactor: 0.65,
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(title, style: Theme.of(context).textTheme.titleLarge),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: notes.length,
                itemBuilder: (context, index) {
                  final note = notes[index];
                  return ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(note.name),
                    onTap: () => Navigator.push<void>(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteScreen(note: note),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
