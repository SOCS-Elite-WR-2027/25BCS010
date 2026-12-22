import 'package:flutter_test/flutter_test.dart';
import 'package:geoglobekids/data/countries_data.dart';
import 'package:geoglobekids/data/quiz_builder.dart';
import 'package:geoglobekids/models/quiz_question.dart';

void main() {
  test('country dataset has 30+ entries and required fields', () {
    expect(kCountries.length, greaterThanOrEqualTo(30));
    final ids = kCountries.map((c) => c.id).toSet();
    expect(ids.length, kCountries.length);
    for (final c in kCountries) {
      expect(c.name.isNotEmpty, true);
      expect(c.capital.isNotEmpty, true);
      expect(c.funFacts, isNotEmpty);
      expect(c.landmarks, isNotEmpty);
    }
  });

  test('quiz builder creates valid questions with correct answer present', () {
    final questions = QuizBuilder.build(countries: kCountries, type: QuizType.flag, easy: true, count: 8);
    expect(questions.length, 8);
    for (final q in questions) {
      expect(q.options.contains(q.options[q.correctIndex]), true);
      expect(q.options.length, 3);
    }
  });
}
