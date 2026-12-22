import 'package:flutter_test/flutter_test.dart';
import 'package:geoglobekids/data/countries_data.dart';
import 'package:geoglobekids/data/leaderboard_data.dart';
import 'package:geoglobekids/data/quiz_builder.dart';
import 'package:geoglobekids/models/quiz_question.dart';

void main() {
  test('country dataset has the exact 20 countries and 7 continents', () {
    expect(kCountries.length, 20);
    expect(kContinents, ['Asia', 'Africa', 'Europe', 'North America', 'South America', 'Australia', 'Antarctica']);
    final ids = kCountries.map((c) => c.id).toSet();
    expect(ids.length, kCountries.length);
    for (final c in kCountries) {
      expect(c.name.isNotEmpty, true);
      expect(c.capital.isNotEmpty, true);
      expect(c.language.isNotEmpty, true);
      expect(c.funFact.isNotEmpty, true);
    }
    final india = kCountries.firstWhere((c) => c.id == 'india');
    expect(india.capital, 'New Delhi');
    expect(india.language, 'Hindi');
    expect(india.funFact, 'Taj Mahal inga thaan iruku!');
    expect(matchesContinent(kCountries.firstWhere((c) => c.id == 'russia'), 'Europe'), true);
    expect(matchesContinent(kCountries.firstWhere((c) => c.id == 'russia'), 'Asia'), true);
  });

  test('leaderboard has the 10 kids plus the local player', () {
    expect(kLeaderboardKids, ['Aarav', 'Diya', 'Arjun', 'Meera', 'Vihaan', 'Ananya', 'Kabir', 'Ishita', 'Aditya', 'Sara']);
    final entries = buildLeaderboard(playerStars: 120, playerVisited: 8);
    expect(entries.length, 11);
    expect(entries.first.name, 'You');
    expect(entries.first.stars, 120);
  });

  test('quiz builder creates valid questions for all four modes', () {
    for (final type in QuizType.values) {
      final questions = QuizBuilder.build(countries: kCountries, type: type, easy: true, count: 8);
      expect(questions.length, 8);
      for (final q in questions) {
        expect(q.correctIndex, greaterThanOrEqualTo(0));
        expect(q.options.length, 3);
        expect(q.options[q.correctIndex].isNotEmpty, true);
      }
    }
    final factQuestion = QuizBuilder.build(countries: [kCountries.first], type: QuizType.fact, easy: true, count: 1).first;
    expect(factQuestion.prompt, kCountries.first.funFact);
  });
}
