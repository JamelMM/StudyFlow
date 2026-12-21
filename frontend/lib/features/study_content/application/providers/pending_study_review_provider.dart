import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';

final pendingStudyReviewProvider =
    NotifierProvider<PendingStudyReview, Set<String>>(PendingStudyReview.new);

class PendingStudyReview extends Notifier<Set<String>> {
  static const _key = 'pending_study_review_subtopic_ids';
  Future<void> _writes = Future.value();

  @override
  Set<String> build() {
    final preferences = ref.watch(sharedPreferencesProvider);
    return Set.unmodifiable(
      preferences.getStringList(_key) ?? const <String>[],
    );
  }

  Future<void> addMissedSubtopics(Iterable<String> subtopicIds) async {
    final next = {...state, ...subtopicIds};
    if (next.length == state.length) return;
    await _save(next);
  }

  Future<void> markReviewed(String subtopicId) async {
    final next = {...state};
    if (!next.remove(subtopicId)) return;
    await _save(next);
  }

  Future<void> clear() async {
    final preferences = ref.read(sharedPreferencesProvider);
    await _writes;
    if (!await preferences.remove(_key)) {
      throw StateError('Could not clear pending study reviews');
    }
    state = const <String>{};
  }

  Future<void> _save(Set<String> next) {
    final preferences = ref.read(sharedPreferencesProvider);
    state = Set.unmodifiable(next);

    // Keep rapid additions and removals in the same order on disk.
    return _writes = _writes.then((_) async {
      try {
        if (!await preferences.setStringList(_key, next.toList())) {
          debugPrint('Could not persist pending study reviews.');
        }
      } catch (error) {
        debugPrint('Could not persist pending study reviews: $error');
      }
    });
  }
}
