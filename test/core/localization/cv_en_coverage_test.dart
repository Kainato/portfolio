import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/features/portfolio/data/cv_markdown_parser.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';

// Textos corridos são sempre diferentes entre PT e EN, então todos precisam de chave em cv_en.json.
List<String> _proseOf(CvProfile profile) => [
  profile.summary,
  for (final experience in profile.experiences) ...experience.bullets,
  for (final project in profile.projects) ...[
    project.summary,
    ...project.bullets,
  ],
  for (final skill in profile.softSkills) skill.description,
  for (final education in profile.education) education.rawText,
];

void main() {
  final profile = CvMarkdownParser.parse(
    File('assets/cv.md').readAsStringSync(),
  );
  final translations =
      (jsonDecode(File('assets/cv_en.json').readAsStringSync())
              as Map<String, dynamic>)
          .cast<String, String>();

  test('every prose string rendered from cv.md has an EN translation', () {
    final prose = _proseOf(profile).where((text) => text.isNotEmpty).toList();
    expect(prose, isNotEmpty, reason: 'Parser produced no prose from cv.md');

    final missing = prose.where((text) => !translations.containsKey(text));
    expect(
      missing,
      isEmpty,
      reason: 'Missing keys in assets/cv_en.json:\n${missing.join('\n')}',
    );
  });

  test('no EN translation in cv_en.json is blank', () {
    final blank = translations.entries
        .where((entry) => entry.value.trim().isEmpty)
        .map((entry) => entry.key);
    expect(blank, isEmpty, reason: 'Blank values: ${blank.join(', ')}');
  });
}
