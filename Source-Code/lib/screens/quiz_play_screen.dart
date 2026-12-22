import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../models/quiz_question.dart';
import '../services/progress_store.dart';

class QuizPlayScreen extends StatefulWidget {
  final ProgressStore store;
  final String title;
  final String quizKey;
  final List<QuizQuestion> questions;
  const QuizPlayScreen({super.key, required this.store, required this.title, required this.quizKey, required this.questions});

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  int _index = 0;
  int _score = 0;
  int _streak = 0;
  int? _selected;
  bool _answered = false;

  QuizQuestion get q => widget.questions[_index];

  void _choose(int i) {
    if (_answered) return;
    final correct = i == q.correctIndex;
    setState(() {
      _selected = i;
      _answered = true;
      if (correct) {
        _score++;
        _streak++;
        _awardCountryStamp(q);
      } else {
        _streak = 0;
      }
    });
  }

  Future<void> _awardCountryStamp(QuizQuestion question) async {
    final index = kCountries.indexWhere((c) => c.id == question.countryId);
    if (index < 0) return;
    final country = kCountries[index];
    await widget.store.visitCountry(
      country.id,
      stampTitle: country.name,
      emoji: country.flagEmoji,
      continent: country.continent,
    );
  }

  Future<void> _next() async {
    if (_index < widget.questions.length - 1) {
      setState(() { _index++; _selected = null; _answered = false; });
    } else {
      await widget.store.recordQuizResult(quizKey: widget.quizKey, score: _score, total: widget.questions.length);
      if (!mounted) return;
      final best = widget.store.progress.bestQuizScores[widget.quizKey] ?? _score;
      showDialog(context: context, builder: (_) => AlertDialog(
        title: const Text('Quiz Complete! 🎉'),
        content: Text('You earned $_score / ${widget.questions.length} stars!\nBest for this mode: $best\n\n${_score >= (widget.questions.length * 0.7).ceil() ? "Amazing explorer!" : "Great try! Play again to earn more stars."}'),
        actions: [TextButton(onPressed: () { Navigator.of(context).pop(); Navigator.of(context).pop(); }, child: const Text('Back to Quizzes'))],
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = this.q;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          LinearProgressIndicator(value: (_index + 1) / widget.questions.length, minHeight: 10, borderRadius: BorderRadius.circular(8)),
          const SizedBox(height: 12),
          Text('Question ${_index + 1} of ${widget.questions.length}  •  ⭐ $_score  •  🔥 Streak $_streak', style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
            Text(q.displayBadge, style: const TextStyle(fontSize: 56)),
            const SizedBox(height: 12),
            Text(q.prompt, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          ]))),
          const SizedBox(height: 16),
          ...List.generate(q.options.length, (i) {
            final isCorrect = i == q.correctIndex;
            final isPicked = i == _selected;
            Color? bg;
            if (_answered && isCorrect) bg = Colors.green.withValues(alpha: 0.18);
            if (_answered && isPicked && !isCorrect) bg = Colors.red.withValues(alpha: 0.12);
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: bg ?? Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _choose(i),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: _answered && isCorrect ? Colors.green : Colors.grey.withValues(alpha: 0.25), width: 1.5)),
                    child: Row(children: [Expanded(child: Text(q.options[i], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))), if (_answered && isCorrect) const Icon(Icons.check_circle, color: Colors.green), if (_answered && isPicked && !isCorrect) const Icon(Icons.cancel, color: Colors.red)]),
                  ),
                ),
              ),
            );
          }),
          if (_answered) Card(color: Colors.amber.withValues(alpha: 0.12), child: Padding(padding: const EdgeInsets.all(12), child: Text(q.explanation, style: const TextStyle(fontWeight: FontWeight.w600)))) ,
          const Spacer(),
          ElevatedButton(onPressed: _answered ? _next : null, child: Text(_index == widget.questions.length - 1 ? 'Finish Quiz' : 'Next Question')),
        ]),
      ),
    );
  }
}
