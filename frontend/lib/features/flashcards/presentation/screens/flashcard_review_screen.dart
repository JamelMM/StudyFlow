import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:frontend/core/widgets/markdown_tables.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcard_progress_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_review_queue_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_study_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

class FlashcardReviewScreen extends ConsumerWidget {
  const FlashcardReviewScreen({super.key});

  void _startReview(
    BuildContext context,
    List<Flashcard> flashcards, {
    int initialIndex = 0,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FlashcardStudyScreen(
          flashcards: List.unmodifiable(flashcards),
          subtopicName: AppLocalizations.of(context).reviewQueue,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  void _retry(WidgetRef ref) {
    ref.invalidate(allFlashcardsStreamProvider);
    ref.invalidate(allFlashcardProgressStreamProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviewQueue = ref.watch(flashcardReviewQueueProvider);

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).flashcardReview)),
      body: SafeArea(
        child: reviewQueue.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => EmptyStateMessage(
            icon: Icons.error_outline,
            title: AppLocalizations.of(context).couldNotLoadYourReviewQueue,
            message: AppLocalizations.of(context).tryLoadingTheFlashcardsAgain,
            buttonText: AppLocalizations.of(context).retry,
            onPressed: () => _retry(ref),
          ),
          data: (flashcards) {
            if (flashcards.isEmpty) {
              return EmptyStateMessage(
                icon: Icons.task_alt,
                title: AppLocalizations.of(context).youAreUpToDate,
                message: AppLocalizations.of(
                  context,
                ).thereAreNoFlashcardsReadyForReview,
                buttonText: AppLocalizations.of(context).back,
                onPressed: () => Navigator.pop(context),
              );
            }

            return ResponsiveContent(
              maxWidth: 760,
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.style_outlined,
                        size: 36,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(
                                context,
                              ).cardsReady(flashcards.length),
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              AppLocalizations.of(
                                context,
                              ).scheduledFlashcardReviews,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () => _startReview(context, flashcards),
                    icon: const Icon(Icons.play_arrow),
                    label: Text(AppLocalizations.of(context).startReview),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    AppLocalizations.of(context).inThisSession,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: flashcards.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final flashcard = flashcards[index];

                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => _startReview(
                              context,
                              flashcards,
                              initialIndex: index,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    child: Text('${index + 1}'),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: MarkdownBody(
                                      data: flashcard.frontMarkdown,
                                      shrinkWrap: true,
                                      styleSheet: readableTablesStyleSheet,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.chevron_right),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
