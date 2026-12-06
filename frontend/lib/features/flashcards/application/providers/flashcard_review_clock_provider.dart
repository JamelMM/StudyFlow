import 'package:flutter_riverpod/flutter_riverpod.dart';

final flashcardReviewClockProvider = StreamProvider.autoDispose<DateTime>((
  ref,
) async* {
  while (true) {
    yield DateTime.now();
    await Future<void>.delayed(const Duration(minutes: 1));
  }
});
