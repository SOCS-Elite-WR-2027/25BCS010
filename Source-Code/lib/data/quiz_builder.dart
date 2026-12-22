import 'dart:math';
import '../models/country.dart';
import '../models/quiz_question.dart';

class QuizBuilder {
  static List<QuizQuestion> build({required List<Country> countries, required QuizType type, required bool easy, int count = 8}) {
    final rand = Random();
    final pool = List<Country>.from(countries)..shuffle(rand);
    final take = pool.take(count.clamp(1, pool.length)).toList();
    return take.map((c) {
      switch (type) {
        case QuizType.flag:
          final options = _pickOptions(countries, c, (x) => x.name, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'flag_${c.id}', type: type, prompt: 'Which country does this flag belong to?', displayBadge: c.flagEmoji, options: options, correctIndex: options.indexOf(c.name), explanation: '${c.flagEmoji} is the flag of ${c.name}. Its capital is ${c.capital}.', countryId: c.id);
        case QuizType.capital:
          final options = _pickOptions(countries, c, (x) => x.capital, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'cap_${c.id}', type: type, prompt: 'What is the capital of ${c.name}?', displayBadge: c.flagEmoji, options: options, correctIndex: options.indexOf(c.capital), explanation: 'The capital of ${c.name} is ${c.capital}.', countryId: c.id);
        case QuizType.language:
          final options = _pickOptions(countries, c, (x) => x.language, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'lang_${c.id}', type: type, prompt: 'Which language is spoken in ${c.name}?', displayBadge: c.flagEmoji, options: options, correctIndex: options.indexOf(c.language), explanation: '${c.name} speaks ${c.language}.', countryId: c.id);
        case QuizType.fact:
          final options = _pickOptions(countries, c, (x) => x.name, easy ? 3 : 4, rand);
          return QuizQuestion(id: 'fact_${c.id}', type: type, prompt: c.funFact, displayBadge: '💡', options: options, correctIndex: options.indexOf(c.name), explanation: 'That fun fact is about ${c.name} ${c.flagEmoji}: ${c.funFact}', countryId: c.id);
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
