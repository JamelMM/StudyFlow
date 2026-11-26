import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/data/repositories/tostore_exam_attempts_repository.dart';
import 'package:frontend/features/exam/domain/repositories/exam_attempts_repository.dart';

final examAttemptsRepositoryProvider = Provider<ExamAttemptsRepository>(
  (ref) => ToStoreExamAttemptsRepository(),
);
