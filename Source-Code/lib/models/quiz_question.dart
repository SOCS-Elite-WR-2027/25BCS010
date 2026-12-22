enum QuizType { flag, capital, language, fact }

class QuizQuestion {
  final String id;
  final QuizType type;
  final String prompt;
  final String displayBadge;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String countryId;

  const QuizQuestion({
    required this.id,
    required this.type,
    required this.prompt,
    required this.displayBadge,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.countryId,
  });
}
