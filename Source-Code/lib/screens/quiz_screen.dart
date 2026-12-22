import 'dart:math';
import 'package:flutter/material.dart';
import '../data/countries.dart';
import '../models/country.dart';
import '../state/app_state.dart';

enum QuizMode { flagToCountry, countryToCapital, landmarkToCountry }

class QuizScreen extends StatefulWidget {
  final VoidCallback? onOpenPassport;
  const QuizScreen({super.key, this.onOpenPassport});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final _random = Random();
  late QuizMode _mode;
  late Country _answer;
  late List<Country> _options;
  String? _pickedId;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _mode = QuizMode.flagToCountry;
    _newQuestion();
  }

  void _newQuestion() {
    final pool = List<Country>.from(kCountries)..shuffle(_random);
    _answer = pool.first;
    _options = pool.take(4).toList()..shuffle(_random);
    _pickedId = null;
    _answered = false;
  }

  void _pick(Country c) {
    if (_answered) return;
    final correct = c.id == _answer.id;
    AppStateScope.read(context).recordQuizAnswer(correct: correct);
    if (correct) {
      AppStateScope.read(context).visitCountry(_answer.id);
    }
    setState(() {
      _pickedId = c.id;
      _answered = true;
    });
  }

  void _next() {
    setState(_newQuestion);
  }

  String get _questionText {
    switch (_mode) {
      case QuizMode.flagToCountry:
        return 'Which country does this flag belong to?';
      case QuizMode.countryToCapital:
        return 'What is the capital of ${_answer.name}?';
      case QuizMode.landmarkToCountry:
        return 'Where can you find ${_answer.landmark}?';
    }
  }

  String get _prompt {
    switch (_mode) {
      case QuizMode.flagToCountry:
        return _answer.flag;
      case QuizMode.countryToCapital:
        return _answer.flag;
      case QuizMode.landmarkToCountry:
        return '🏟️';
    }
  }

  String _optionLabel(Country c) {
    switch (_mode) {
      case QuizMode.flagToCountry:
        return c.name;
      case QuizMode.countryToCapital:
        return c.capital;
      case QuizMode.landmarkToCountry:
        return '${c.flag}  ${c.name}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    return ListView(
      key: const ValueKey('quiz'),
      padding: const EdgeInsets.all(16),
      children: [
        _ScoreHeader(score: app.quizScore, total: app.quizTotal, onReset: () { AppStateScope.read(context).resetQuiz(); setState(_newQuestion); }),
        const SizedBox(height: 14),
        _ModePicker(
          mode: _mode,
          onChanged: (m) => setState(() {
            _mode = m;
            _newQuestion();
          }),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(_prompt, style: const TextStyle(fontSize: 72)),
                const SizedBox(height: 10),
                Text(
                  _questionText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF263238)),
                ),
                const SizedBox(height: 6),
                Text(
                  _mode == QuizMode.landmarkToCountry ? _answer.landmark : 'Pick the right answer!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF607D8B), fontSize: 14),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        ..._options.map((c) => _AnswerOption(
              label: _optionLabel(c),
              color: c.color,
              state: _optionState(c),
              onTap: () => _pick(c),
            )),
        const SizedBox(height: 10),
        if (_answered) _FeedbackCard(correct: _pickedId == _answer.id, answer: _answer, mode: _mode),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _next,
                icon: const Icon(Icons.skip_next),
                label: const Text('Next Question'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Color(0xFF1E88E5)),
                  foregroundColor: const Color(0xFF1E88E5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: widget.onOpenPassport,
                icon: const Icon(Icons.badge),
                label: const Text('My Passport'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  _OptionState _optionState(Country c) {
    if (!_answered) return _OptionState.idle;
    if (c.id == _answer.id) return _OptionState.correct;
    if (c.id == _pickedId) return _OptionState.wrong;
    return _OptionState.dimmed;
  }
}

enum _OptionState { idle, correct, wrong, dimmed }

class _AnswerOption extends StatelessWidget {
  final String label;
  final Color color;
  final _OptionState state;
  final VoidCallback onTap;
  const _AnswerOption({required this.label, required this.color, required this.state, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color border;
    Color text;
    IconData? icon;
    switch (state) {
      case _OptionState.idle:
        bg = Colors.white;
        border = const Color(0xFFCFD8DC);
        text = const Color(0xFF37474F);
        icon = null;
        break;
      case _OptionState.correct:
        bg = const Color(0xFFE8F5E9);
        border = const Color(0xFF43A047);
        text = const Color(0xFF2E7D32);
        icon = Icons.check_circle;
        break;
      case _OptionState.wrong:
        bg = const Color(0xFFFFEBEE);
        border = const Color(0xFFE53935);
        text = const Color(0xFFC62828);
        icon = Icons.cancel;
        break;
      case _OptionState.dimmed:
        bg = const Color(0xFFFAFAFA);
        border = const Color(0xFFE0E0E0);
        text = const Color(0xFF9E9E9E);
        icon = null;
        break;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border, width: 1.6),
          ),
          child: Row(
            children: [
              Expanded(child: Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: text))),
              if (icon != null) Icon(icon, color: border),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  final bool correct;
  final Country answer;
  final QuizMode mode;
  const _FeedbackCard({required this.correct, required this.answer, required this.mode});

  @override
  Widget build(BuildContext context) {
    final msg = correct
        ? 'Correct! Great exploring! 🎉'
        : 'Good try! The answer is ${mode == QuizMode.countryToCapital ? answer.capital : answer.name}.';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: correct ? const Color(0xFFE8F5E9) : const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: correct ? const Color(0xFFA5D6A7) : const Color(0xFFFFCC80)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(correct ? '🌟' : '💡', style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(msg, style: TextStyle(fontWeight: FontWeight.w800, color: correct ? const Color(0xFF2E7D32) : const Color(0xFFE65100))),
                const SizedBox(height: 4),
                Text(answer.funFact, style: const TextStyle(color: Color(0xFF5D4037), height: 1.35)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreHeader extends StatelessWidget {
  final int score;
  final int total;
  final VoidCallback onReset;
  const _ScoreHeader({required this.score, required this.total, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFFB300), Color(0xFFFF7043)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Text('🧠', style: TextStyle(fontSize: 34)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Geo Quiz', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                Text('Score: $score / $total', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          TextButton(
            onPressed: onReset,
            style: TextButton.styleFrom(foregroundColor: Colors.white, backgroundColor: Colors.white.withValues(alpha: 0.2)),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}

class _ModePicker extends StatelessWidget {
  final QuizMode mode;
  final ValueChanged<QuizMode> onChanged;
  const _ModePicker({required this.mode, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    Widget chip(String label, QuizMode value) {
      final selected = mode == value;
      return ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onChanged(value),
        selectedColor: const Color(0xFFFFB300),
        labelStyle: TextStyle(color: selected ? Colors.white : const Color(0xFF37474F), fontWeight: FontWeight.w700),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        chip('Guess the Flag', QuizMode.flagToCountry),
        chip('Capital City', QuizMode.countryToCapital),
        chip('Landmark', QuizMode.landmarkToCountry),
      ],
    );
  }
}
