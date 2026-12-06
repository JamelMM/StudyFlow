import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcard_progress_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_review_queue_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_study_screen.dart';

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
          subtopicName: 'Review queue',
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
      appBar: AppBar(title: const Text('Flashcard review')),
      body: SafeArea(
        child: reviewQueue.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => EmptyStateMessage(
            icon: Icons.error_outline,
            title: 'Could not load your review queue.',
            message: 'Try loading the flashcards again.',
            buttonText: 'Retry',
            onPressed: () => _retry(ref),
          ),
          data: (flashcards) {
            if (flashcards.isEmpty) {
              return EmptyStateMessage(
                icon: Icons.task_alt,
                title: 'You are up to date.',
                message: 'There are no flashcards ready for review.',
                buttonText: 'Back',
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
                              '${flashcards.length} ${flashcards.length == 1 ? 'card' : 'cards'} ready',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Scheduled reviews come first, followed by new cards.',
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
                    label: const Text('Start review'),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'In this session',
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
