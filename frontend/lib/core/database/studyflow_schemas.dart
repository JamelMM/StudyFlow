import 'package:tostore/tostore.dart';

const subjectSchema = TableSchema(
  name: 'subjects',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
  ],
);

final topicSchema = TableSchema(
  name: 'topics',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'subjectId', type: DataType.text, nullable: false),
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_topics_subject',
      fields: ['subjectId'],
      referencedTable: 'subjects',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final subtopicSchema = TableSchema(
  name: 'subtopics',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'topicId', type: DataType.text, nullable: false),
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_subtopics_topic',
      fields: ['topicId'],
      referencedTable: 'topics',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final flashcardSchema = TableSchema(
  name: 'flashcards',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'subtopicId', type: DataType.text, nullable: false),
    FieldSchema(name: 'frontMarkdown', type: DataType.text, nullable: false),
    FieldSchema(name: 'backMarkdown', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_flashcards_subtopic',
      fields: ['subtopicId'],
      referencedTable: 'subtopics',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final flashcardProgressSchema = TableSchema(
  name: 'flashcard_progress',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(
      name: 'flashcardId',
      type: DataType.text,
      nullable: false,
      unique: true,
    ),
    FieldSchema(name: 'repetitions', type: DataType.integer, nullable: false),
    FieldSchema(name: 'intervalDays', type: DataType.integer, nullable: false),
    FieldSchema(name: 'easeFactor', type: DataType.double, nullable: false),
    FieldSchema(name: 'nextReviewAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'lastReviewedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_flashcard_progress_flashcard',
      fields: ['flashcardId'],
      referencedTable: 'flashcards',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final studyNoteSchema = TableSchema(
  name: 'study_notes',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'subtopicId', type: DataType.text, nullable: false),
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(name: 'markdownText', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_study_notes_subtopic',
      fields: ['subtopicId'],
      referencedTable: 'subtopics',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final quizSchema = TableSchema(
  name: 'quizzes',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'topicId', type: DataType.text, nullable: false),
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_quizzes_topic',
      fields: ['topicId'],
      referencedTable: 'topics',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final questionSchema = TableSchema(
  name: 'questions',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'quizId', type: DataType.text, nullable: false),
    FieldSchema(name: 'subtopicId', type: DataType.text, nullable: false),
    FieldSchema(name: 'markdownText', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
    FieldSchema(
      name: 'explanationMarkdown',
      type: DataType.text,
      nullable: true,
    ),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_questions_quiz',
      fields: ['quizId'],
      referencedTable: 'quizzes',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
    ForeignKeySchema(
      name: 'fk_questions_subtopic',
      fields: ['subtopicId'],
      referencedTable: 'subtopics',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final answerOptionSchema = TableSchema(
  name: 'answer_options',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'questionId', type: DataType.text, nullable: false),
    FieldSchema(name: 'markdownText', type: DataType.text, nullable: false),
    FieldSchema(name: 'isCorrect', type: DataType.boolean, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_answer_options_question',
      fields: ['questionId'],
      referencedTable: 'questions',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

const examSectionSchema = TableSchema(
  name: 'exam_sections',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
  ],
);

final examTipSchema = TableSchema(
  name: 'exam_tips',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'examSectionId', type: DataType.text, nullable: false),
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(name: 'markdownText', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_exam_tips_section',
      fields: ['examSectionId'],
      referencedTable: 'exam_sections',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final practiceExamSchema = TableSchema(
  name: 'practice_exams',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'examSectionId', type: DataType.text, nullable: false),
    FieldSchema(name: 'name', type: DataType.text, nullable: false),
    FieldSchema(
      name: 'passingPercentage',
      type: DataType.integer,
      nullable: false,
    ),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(
      name: 'durationMinutes',
      type: DataType.integer,
      nullable: true,
    ),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_practice_exams_exam_section',
      fields: ['examSectionId'],
      referencedTable: 'exam_sections',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final practiceExamQuestionSchema = TableSchema(
  name: 'practice_exam_questions',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'practiceExamId', type: DataType.text, nullable: false),
    FieldSchema(name: 'subtopicId', type: DataType.text, nullable: true),
    FieldSchema(name: 'markdownText', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
    FieldSchema(
      name: 'explanationMarkdown',
      type: DataType.text,
      nullable: true,
    ),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_practice_exam_questions_exam',
      fields: ['practiceExamId'],
      referencedTable: 'practice_exams',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
    ForeignKeySchema(
      name: 'fk_practice_exam_questions_subtopic',
      fields: ['subtopicId'],
      referencedTable: 'subtopics',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.setNull,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final practiceExamAnswerOptionSchema = TableSchema(
  name: 'practice_exam_answer_options',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(
      name: 'practiceExamQuestionId',
      type: DataType.text,
      nullable: false,
    ),
    FieldSchema(name: 'markdownText', type: DataType.text, nullable: false),
    FieldSchema(name: 'createdAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'updatedAt', type: DataType.text, nullable: true),
    FieldSchema(name: 'isCorrect', type: DataType.boolean, nullable: false),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_practice_exam_answer_options_question',
      fields: ['practiceExamQuestionId'],
      referencedTable: 'practice_exam_questions',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final examAttemptSchema = TableSchema(
  name: 'exam_attempts',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'practiceExamId', type: DataType.text, nullable: false),
    FieldSchema(name: 'startedAt', type: DataType.text, nullable: false),
    FieldSchema(name: 'completedAt', type: DataType.text, nullable: false),
    FieldSchema(
      name: 'correctAnswersCount',
      type: DataType.integer,
      nullable: false,
    ),
    FieldSchema(
      name: 'totalQuestions',
      type: DataType.integer,
      nullable: false,
    ),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_exam_attempts_exam',
      fields: ['practiceExamId'],
      referencedTable: 'practice_exams',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final examAttemptAnswerSchema = TableSchema(
  name: 'exam_attempt_answers',
  primaryKeyConfig: PrimaryKeyConfig(
    name: 'id',
    type: PrimaryKeyType.timestampBased,
  ),
  fields: [
    FieldSchema(name: 'examAttemptId', type: DataType.text, nullable: false),
    FieldSchema(
      name: 'practiceExamQuestionId',
      type: DataType.text,
      nullable: false,
    ),
    FieldSchema(
      name: 'selectedAnswerOptionId',
      type: DataType.text,
      nullable: false,
    ),
    FieldSchema(name: 'isCorrect', type: DataType.boolean, nullable: false),
  ],
  foreignKeys: [
    ForeignKeySchema(
      name: 'fk_exam_attempts_answers_attempt',
      fields: ['examAttemptId'],
      referencedTable: 'exam_attempts',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.cascade,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
    ForeignKeySchema(
      name: 'fk_exam_attempts_answers_question',
      fields: ['practiceExamQuestionId'],
      referencedTable: 'practice_exam_questions',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.restrict,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),

    ForeignKeySchema(
      name: 'fk_exam_attempts_answers_selected_option',
      fields: ['selectedAnswerOptionId'],
      referencedTable: 'practice_exam_answer_options',
      referencedFields: ['id'],
      onDelete: ForeignKeyCascadeAction.restrict,
      onUpdate: ForeignKeyCascadeAction.cascade,
    ),
  ],
);

final studyFlowSchemas = [
  subjectSchema,
  topicSchema,
  subtopicSchema,
  flashcardSchema,
  flashcardProgressSchema,
  studyNoteSchema,
  quizSchema,
  questionSchema,
  answerOptionSchema,
  examSectionSchema,
  examTipSchema,
  practiceExamSchema,
  practiceExamQuestionSchema,
  practiceExamAnswerOptionSchema,
  examAttemptSchema,
  examAttemptAnswerSchema,
];
