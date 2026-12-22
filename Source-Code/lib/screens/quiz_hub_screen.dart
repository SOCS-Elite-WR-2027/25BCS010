import 'package:flutter/material.dart';
import '../data/countries_data.dart';
import '../data/quiz_builder.dart';
import '../models/quiz_question.dart';
import '../services/progress_store.dart';
import 'quiz_play_screen.dart';

class QuizHubScreen extends StatelessWidget {
  final ProgressStore store;
  const QuizHubScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Choose a Quiz', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 6),
        const Text('Test your world knowledge and earn stars!'),
        const SizedBox(height: 16),
        _quizCard(context, title: 'Flag Quiz', subtitle: 'Match flags to countries', emoji: '🏳️', color: const Color(0xFF0284C7), type: QuizType.flag),
        _quizCard(context, title: 'Capital & Map Quiz', subtitle: 'Find the right capital city', emoji: '🏙️', color: const Color(0xFFF59E0B), type: QuizType.capital),
        _quizCard(context, title: 'Animals & Fun Facts', subtitle: 'Discover amazing world facts', emoji: '🦁', color: const Color(0xFF10B981), type: QuizType.fact),
      ],
    );
  }

  Widget _quizCard(BuildContext context, {required String title, required String subtitle, required String emoji, required Color color, required QuizType type}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(backgroundColor: color.withValues(alpha: 0.15), radius: 28, child: Text(emoji, style: const TextStyle(fontSize: 28))),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              Text(subtitle),
            ])),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: ElevatedButton(onPressed: () => _start(context, type, true, title), child: const Text('Easy'))),
            const SizedBox(width: 10),
            Expanded(child: OutlinedButton(onPressed: () => _start(context, type, false, title), child: const Text('Explorer'))),
          ]),
        ]),
      ),
    );
  }

  void _start(BuildContext context, QuizType type, bool easy, String title) {
    final questions = QuizBuilder.build(countries: kCountries, type: type, easy: easy, count: 8);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => QuizPlayScreen(store: store, title: title, quizKey: '${type.name}_${easy ? 'easy' : 'hard'}', questions: questions)));
  }
}
