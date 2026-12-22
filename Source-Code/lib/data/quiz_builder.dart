import 'dart:math';
import '../models/country.dart';
import '../models/quiz_question.dart';

class QuizBuilder {
  static List<QuizQuestion> build({required List<Country> countries, required QuizType type, required bool easy, int count = 8}) {
    final rand = Random();
    final pool = List<Country>.from(countries)..shuffle(rand);
    final take = pool.take(count.clamp(4, pool.length)).toList();
    return take.map((c) {
      switch (type) {
        case QuizType.flag:
          final options = _pickOptions(countries, c, (x) => x.name, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'flag_${c.id}', type: type, prompt: 'Which country does this flag belong to?', displayBadge: c.flagEmoji, options: options, correctIndex: options.indexOf(c.name), explanation: '${c.flagEmoji} is the flag of ${c.name}. Its capital is ${c.capital}.', countryId: c.id);
        case QuizType.capital:
          final options = _pickOptions(countries, c, (x) => x.capital, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'cap_${c.id}', type: type, prompt: 'What is the capital of ${c.name}?', displayBadge: c.flagEmoji, options: options, correctIndex: options.indexOf(c.capital), explanation: 'The capital of ${c.name} is ${c.capital}.', countryId: c.id);
        case QuizType.animal:
          final animal = c.animals.first;
          final options = _pickOptions(countries, c, (x) => x.animals.first, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'animal_${c.id}', type: type, prompt: 'Which animal is famous in ${c.name}?', displayBadge: c.flagEmoji, options: options, correctIndex: options.indexOf(animal), explanation: '${c.name} is famous for the ${animal.toLowerCase()}.', countryId: c.id);
        case QuizType.fact:
          final correct = c.name;
          final options = _pickOptions(countries, c, (x) => x.name, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'fact_${c.id}', type: type, prompt: c.funFacts.first, displayBadge: '💡', options: options, correctIndex: options.indexOf(correct), explanation: 'That fun fact is about ${c.name} ${c.flagEmoji}.', countryId: c.id);
      }
    }).toList();
  }

  static List<String> _pickOptions(List<Country> all, Country correct, String Function(Country) pick, int n, Random rand) {
    final set = <String>{pick(correct)};
    final others = List<Country>.from(all)..shuffle(rand);
    for (final c in others) {
      if (set.length >= n) break;
      set.add(pick(c));
    }
    final list = set.toList()..shuffle(rand);
    return list;
  }
}
