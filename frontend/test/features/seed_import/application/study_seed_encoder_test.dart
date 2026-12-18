import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/seed_import/application/study_seed_encoder.dart';
import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';

void main() {
  const parser = StudySeedParser();
  const encoder = StudySeedEncoder();
  const validation = StudySeedValidation();

  test('round trips study content and practice exams in the seed format', () {
    const options = [
      {'markdownText': 'Correct', 'isCorrect': true},
      {'markdownText': 'Incorrect', 'isCorrect': false},
      {'markdownText': 'Also incorrect', 'isCorrect': false},
    ];
    const content = {
      'version': 1,
      'subjects': [
        {
          'name': 'Development',
          'topics': [
            {
              'name': 'OOP',
              'subtopics': [
                {
                  'name': 'Encapsulation',
                  'studyNotes': [
                    {
                      'name': 'Definition',
                      'markdownText': '## State\n\nPrivate',
                    },
                  ],
                  'flashcards': [
                    {
                      'frontMarkdown': 'What is encapsulation?',
                      'backMarkdown': 'Protecting state.',
                    },
                  ],
                },
              ],
              'quiz': {
                'name': 'OOP quiz',
                'questions': [
                  {
                    'markdownText': 'What is private?',
                    'subtopic': 'Encapsulation',
                    'explanationMarkdown': 'See the **definition**.',
                    'answerOptions': options,
                  },
                ],
              },
            },
          ],
        },
      ],
      'examSections': [
        {
          'name': 'AP1',
          'tips': [
            {'name': 'Timing', 'markdownText': 'Read the question twice.'},
          ],
          'practiceExams': [
            {
              'name': 'AP1 practice',
              'passingPercentage': 50,
              'durationMinutes': 90,
              'questions': [
                {
                  'markdownText': 'Define encapsulation.',
                  'explanationMarkdown': 'State stays private.',
                  'subtopic': {
                    'subject': 'Development',
                    'topic': 'OOP',
                    'subtopic': 'Encapsulation',
                  },
                  'answerOptions': options,
                },
              ],
            },
          ],
        },
      ],
    };

    final exported = encoder.encode(parser.parse(jsonEncode(content)));

    expect(jsonDecode(exported), content);
    expect(validation.validate(parser.parse(exported)), isNull);
  });

  test('keeps tips-only exports valid without requiring any study content', () {
    final seed = parser.parse('''
      {"version":1,"examSections":[{"name":"AP1","tips":[
        {"name":"Timing","markdownText":"Check the clock."}
      ]}]}
    ''');

    final imported = parser.parse(encoder.encode(seed));

    expect(imported.subjects, isEmpty);
    expect(imported.examSections.single.practiceExams, isEmpty);
    expect(imported.examSections.single.tips.single.name, 'Timing');
    expect(validation.validate(imported), isNull);
  });
}
