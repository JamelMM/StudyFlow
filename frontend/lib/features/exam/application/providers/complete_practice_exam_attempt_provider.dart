import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/providers/exam_attempts_repository_provider.dart';
import 'package:frontend/features/exam/application/use_cases/complete_practice_exam_attempt.dart';

final completePracticeExamAttemptProvider =
    Provider<CompletePracticeExamAttempt>((ref) {
      return CompletePracticeExamAttempt(
        examAttemptsRepository: ref.watch(examAttemptsRepositoryProvider),
      );
    });
