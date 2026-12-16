import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcards_stream_provider.dart';
import 'package:frontend/features/seed_import/presentation/import_seed_screen.dart';
import 'package:frontend/features/flashcards/application/providers/topic_flashcards_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/subjects_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/topics_stream_provider.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/study_content/presentation/screens/topic_detail_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

class FlashcardLibraryScreen extends ConsumerWidget {
  const FlashcardLibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectsAsync = ref.watch(subjectsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).flashcardLibrary),
      ),
      body: ResponsiveContent(
        maxWidth: 1100,
        padding: EdgeInsets.zero,
        child: subjectsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(
            child: Text(AppLocalizations.of(context).couldNotLoadSubjects),
          ),
          data: (subjects) {
            final content = subjects.isEmpty
                ? null
                : ref.watch(allFlashcardsStreamProvider);
            if (content != null && content.isLoading && !content.hasValue) {
              return const Center(child: CircularProgressIndicator());
            }

            if (subjects.isEmpty || content?.asData?.value.isEmpty == true) {
              final l10n = AppLocalizations.of(context);
              return EmptyStateMessage(
                icon: Icons.style_outlined,
                title: l10n.noFlashcardsAvailable,
                message: l10n.importFlashcardsToGetStarted,
                buttonText: l10n.importSeed,
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(builder: (_) => const ImportSeedScreen()),
                ),
              );
            }

            final sortedSubjects = [...subjects]
              ..sort((a, b) => a.name.compareTo(b.name));

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: sortedSubjects.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return _SubjectFlashcardSection(subject: sortedSubjects[index]);
              },
            );
          },
        ),
      ),
    );
  }
}

class _SubjectFlashcardSection extends ConsumerWidget {
  const _SubjectFlashcardSection({required this.subject});

  final Subject subject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topicsAsync = ref.watch(topicsStreamProvider(subject.id));

    return Card(
      margin: EdgeInsets.zero,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.antiAlias,
      child: topicsAsync.when(
        loading: () => ListTile(
          leading: const Icon(Icons.folder_outlined),
          title: Text(subject.name),
          subtitle: Text(AppLocalizations.of(context).loadingTopics),
        ),
        error: (error, stackTrace) => ListTile(
          leading: const Icon(Icons.error_outline),
          title: Text(subject.name),
          subtitle: Text(AppLocalizations.of(context).couldNotLoadTopics),
        ),
        data: (topics) {
          final sortedTopics = [...topics]
            ..sort((a, b) => a.name.compareTo(b.name));

          return ExpansionTile(
            leading: const Icon(Icons.folder_outlined),
            title: Text(subject.name),
            subtitle: Text(
              AppLocalizations.of(context).topicCount(topics.length),
            ),
            children: [
              for (final topic in sortedTopics)
                _TopicFlashcardTile(topic: topic),
            ],
          );
        },
      ),
    );
  }
}

class _TopicFlashcardTile extends ConsumerWidget {
  const _TopicFlashcardTile({required this.topic});

  final Topic topic;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flashcardsAsync = ref.watch(topicFlashcardsStreamProvider(topic.id));
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
    final background = isDarkMode
        ? colorScheme.surfaceContainerHigh
        : const Color(0xFFDCE5FF);
    final foreground = isDarkMode
        ? colorScheme.onSurface
        : const Color(0xFF304C89);

    Widget flashcardCollectionCard(Widget child) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        child: Card(
          margin: EdgeInsets.zero,
          elevation: 1,
          color: background,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: foreground.withValues(alpha: 0.16)),
          ),
          child: child,
        ),
      );
    }

    return flashcardsAsync.when(
      loading: () => flashcardCollectionCard(
        ListTile(
          iconColor: foreground,
          textColor: foreground,
          leading: const Icon(Icons.style_outlined),
          title: Text(topic.name),
          subtitle: Text(AppLocalizations.of(context).loadingFlashcardsMessage),
        ),
      ),
      error: (error, stackTrace) => flashcardCollectionCard(
        ListTile(
          iconColor: foreground,
          textColor: foreground,
          leading: const Icon(Icons.error_outline),
          title: Text(topic.name),
          subtitle: Text(AppLocalizations.of(context).couldNotLoadFlashcards),
        ),
      ),
      data: (flashcards) {
        if (flashcards.isEmpty) {
          return const SizedBox.shrink();
        }

        final count = flashcards.length;

        return flashcardCollectionCard(
          ListTile(
            iconColor: foreground,
            textColor: foreground,
            leading: const Icon(Icons.style_outlined),
            title: Text(
              topic.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(AppLocalizations.of(context).flashcardCount(count)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      TopicDetailScreen(topic: topic, initialPageIndex: 2),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
