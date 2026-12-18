import 'package:frontend/core/database/studyflow_schemas.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:tostore/tostore.dart';

typedef _Row = Map<String, dynamic>;

class ToStoreSeedExportReader {
  const ToStoreSeedExportReader(this.database);

  final ToStore database;

  Future<StudySeed> read() async {
    final tables = [
      subjectSchema,
      topicSchema,
      subtopicSchema,
      studyNoteSchema,
      flashcardSchema,
      quizSchema,
      questionSchema,
      answerOptionSchema,
      examSectionSchema,
      examTipSchema,
      practiceExamSchema,
      practiceExamQuestionSchema,
      practiceExamAnswerOptionSchema,
    ];
    final entries = await Future.wait(
      tables.map((table) async => MapEntry(table.name, await _readRows(table))),
    );
    final rowsByTable = Map.fromEntries(entries);
    List<_Row> rows(TableSchema table) => rowsByTable[table.name]!;

    final topicsBySubject = _group(rows(topicSchema), 'subjectId');
    final subtopicsByTopic = _group(rows(subtopicSchema), 'topicId');
    final notesBySubtopic = _group(rows(studyNoteSchema), 'subtopicId');
    final cardsBySubtopic = _group(rows(flashcardSchema), 'subtopicId');
    final quizzesByTopic = _group(rows(quizSchema), 'topicId');
    final questionsByQuiz = _group(rows(questionSchema), 'quizId');
    final answersByQuestion = _group(rows(answerOptionSchema), 'questionId');
    final tipsBySection = _group(rows(examTipSchema), 'examSectionId');
    final examsBySection = _group(rows(practiceExamSchema), 'examSectionId');
    final questionsByExam = _group(
      rows(practiceExamQuestionSchema),
      'practiceExamId',
    );
    final answersByExamQuestion = _group(
      rows(practiceExamAnswerOptionSchema),
      'practiceExamQuestionId',
    );
    final subtopicReferences = <String, SeedSubtopicReference>{};

    SeedQuiz? readQuiz(_Row topic) {
      final quiz = quizzesByTopic[_id(topic)]?.single;
      if (quiz == null) return null;
      return SeedQuiz(
        name: quiz['name'] as String,
        questions: [
          for (final question in questionsByQuiz[_id(quiz)] ?? const <_Row>[])
            SeedQuestion(
              markdownText: question['markdownText'] as String,
              subtopicName:
                  subtopicReferences[question['subtopicId'].toString()]
                      ?.subtopicName,
              explanationMarkdown: question['explanationMarkdown'] as String?,
              answerOptions: _answers(answersByQuestion[_id(question)]),
            ),
        ],
      );
    }

    SeedTopic readTopic(_Row topic) {
      final subtopics = [
        for (final subtopic in subtopicsByTopic[_id(topic)] ?? const <_Row>[])
          SeedSubtopic(
            name: subtopic['name'] as String,
            studyNotes: [
              for (final note
                  in notesBySubtopic[_id(subtopic)] ?? const <_Row>[])
                SeedStudyNote(
                  name: note['name'] as String,
                  markdownText: note['markdownText'] as String,
                ),
            ],
            flashcards: [
              for (final card
                  in cardsBySubtopic[_id(subtopic)] ?? const <_Row>[])
                SeedFlashcard(
                  frontMarkdown: card['frontMarkdown'] as String,
                  backMarkdown: card['backMarkdown'] as String,
                ),
            ],
          ),
      ];
      return SeedTopic(
        name: topic['name'] as String,
        subtopics: subtopics,
        quiz: readQuiz(topic),
      );
    }

    for (final subject in rows(subjectSchema)) {
      for (final topic in topicsBySubject[_id(subject)] ?? const <_Row>[]) {
        for (final subtopic in subtopicsByTopic[_id(topic)] ?? const <_Row>[]) {
          subtopicReferences[_id(subtopic)] = SeedSubtopicReference(
            subjectName: subject['name'] as String,
            topicName: topic['name'] as String,
            subtopicName: subtopic['name'] as String,
          );
        }
      }
    }

    return StudySeed(
      version: 1,
      subjects: [
        for (final subject in rows(subjectSchema))
          SeedSubject(
            name: subject['name'] as String,
            topics: [
              for (final topic
                  in topicsBySubject[_id(subject)] ?? const <_Row>[])
                readTopic(topic),
            ],
          ),
      ],
      examSections: [
        for (final section in rows(examSectionSchema))
          SeedExamSection(
            name: section['name'] as String,
            tips: [
              for (final tip in tipsBySection[_id(section)] ?? const <_Row>[])
                SeedExamTip(
                  name: tip['name'] as String,
                  markdownText: tip['markdownText'] as String,
                ),
            ],
            practiceExams: [
              for (final exam in examsBySection[_id(section)] ?? const <_Row>[])
                SeedPracticeExam(
                  name: exam['name'] as String,
                  passingPercentage: int.parse(
                    exam['passingPercentage'].toString(),
                  ),
                  durationMinutes: int.tryParse(
                    exam['durationMinutes'].toString(),
                  ),
                  questions: [
                    for (final question
                        in questionsByExam[_id(exam)] ?? const <_Row>[])
                      SeedPracticeExamQuestion(
                        markdownText: question['markdownText'] as String,
                        explanationMarkdown:
                            question['explanationMarkdown'] as String?,
                        subtopicReference: question['subtopicId'] == null
                            ? null
                            : subtopicReferences[question['subtopicId']
                                  .toString()]!,
                        answerOptions: _answers(
                          answersByExamQuestion[_id(question)],
                        ),
                      ),
                  ],
                ),
            ],
          ),
      ],
    );
  }

  Future<List<_Row>> _readRows(TableSchema table) async {
    const pageSize = 1000;
    final rows = <_Row>[];
    String? lastId;
    while (true) {
      final query = database.query(table.name);
      if (lastId != null) query.where('id', '>', lastId);
      final result = await query.orderByAsc('id').limit(pageSize);
      if (result.hasErrors) {
        throw StateError('Could not export ${table.name}: ${result.message}');
      }
      rows.addAll(result.data);
      if (result.data.length < pageSize) return rows;
      lastId = _id(result.data.last);
    }
  }

  static String _id(_Row row) => row['id'].toString();

  static Map<String, List<_Row>> _group(List<_Row> rows, String parentField) {
    final grouped = <String, List<_Row>>{};
    for (final row in rows) {
      grouped.putIfAbsent(row[parentField].toString(), () => []).add(row);
    }
    return grouped;
  }

  static List<SeedAnswerOption> _answers(List<_Row>? rows) => [
    for (final row in rows ?? const <_Row>[])
      SeedAnswerOption(
        markdownText: row['markdownText'] as String,
        isCorrect: row['isCorrect'].toString() == 'true',
      ),
  ];
}
