import 'package:flutter/material.dart';
import '../data/countries.dart';
import '../models/country.dart';
import '../state/app_state.dart';
import 'country_detail_screen.dart';

class TripScreen extends StatefulWidget {
  const TripScreen({super.key});

  @override
  State<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends State<TripScreen> {
  late Country _destination;
  int _step = 0;

  @override
  void initState() {
    super.initState();
    _destination = kCountries.first;
  }

  List<_TripStep> get _steps => [
        _TripStep('🧳', 'Pack your bags', 'Get ready for an adventure to ${_destination.name}! Don\'t forget your curiosity.'),
        _TripStep('✈️', 'Fly to ${_destination.name}', 'Zoom! You\'re flying across the world to ${_destination.continent}. Look out the window!'),
        _TripStep('👋', 'Say hello', 'When you arrive, greet everyone with "${_destination.greeting}" in ${_destination.language}.'),
        _TripStep('📸', 'Visit ${_destination.landmark}', 'You made it to ${_destination.landmark}! Take a photo to remember this moment.'),
        _TripStep('🐾', 'Meet the ${_destination.animal}', 'Look! A ${_destination.animal}! ${_destination.name} is famous for this amazing animal.'),
        _TripStep('🍽️', 'Taste ${_destination.food}', 'Yum! You try some ${_destination.food}. It tastes amazing!'),
        _TripStep('🛂', 'Collect your stamp', 'Trip complete! Add the ${_destination.flag} ${_destination.name} stamp to your passport.'),
      ];

  void _next() {
    if (_step < _steps.length - 1) {
      setState(() => _step++);
    } else {
      AppStateScope.read(context).visitCountry(_destination.id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Passport stamp collected for ${_destination.name}! ${_destination.flag}'),
          backgroundColor: const Color(0xFF43A047),
          behavior: SnackBarBehavior.floating,
        ),
      );
      setState(() => _step = 0);
    }
  }

  void _back() {
    if (_step > 0) setState(() => _step--);
  }

  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final steps = _steps;
    final current = steps[_step];
    final isLast = _step == steps.length - 1;
    final visited = app.isVisited(_destination.id);

    return ListView(
      key: const ValueKey('trip'),
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF26A69A), Color(0xFF66BB6A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              const Text('✈️', style: TextStyle(fontSize: 40)),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Virtual Trip', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                    SizedBox(height: 4),
                    Text('Pick a destination and travel the world!', style: TextStyle(color: Colors.white, fontSize: 14)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text('Choose a destination', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF263238))),
        const SizedBox(height: 10),
        SizedBox(
          height: 96,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: kCountries.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final c = kCountries[index];
              final selected = c.id == _destination.id;
              return GestureDetector(
                onTap: () => setState(() {
                  _destination = c;
                  _step = 0;
                }),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 84,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: selected ? c.color.withValues(alpha: 0.12) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: selected ? c.color : const Color(0xFFE0E0E0), width: selected ? 2 : 1),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(c.flag, style: const TextStyle(fontSize: 30)),
                      const SizedBox(height: 6),
                      Text(
                        c.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: selected ? c.color : const Color(0xFF546E7A)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(_destination.flag, style: const TextStyle(fontSize: 28)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Trip to ${_destination.name}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF263238))),
                          Text('Step ${_step + 1} of ${steps.length}', style: const TextStyle(color: Color(0xFF607D8B), fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    if (visited)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(12)),
                        child: const Text('Stamped', style: TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.w800, fontSize: 11)),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (_step + 1) / steps.length,
                    minHeight: 10,
                    backgroundColor: const Color(0xFFE0F2F1),
                    valueColor: AlwaysStoppedAnimation<Color>(_destination.color),
                  ),
                ),
                const SizedBox(height: 20),
                Center(child: Text(current.emoji, style: const TextStyle(fontSize: 56))),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    current.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: _destination.color),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  current.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15, height: 1.45, color: Color(0xFF455A64)),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: _step == 0 ? null : _back,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text('Back'),
                    ),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: _next,
                      icon: Icon(isLast ? Icons.verified : Icons.arrow_forward),
                      label: Text(isLast ? 'Collect Stamp' : 'Next Stop'),
                      style: ElevatedButton.styleFrom(backgroundColor: _destination.color, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CountryDetailScreen(countryId: _destination.id))),
          icon: const Icon(Icons.menu_book),
          label: Text('Learn more about ${_destination.name}'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            side: BorderSide(color: _destination.color),
            foregroundColor: _destination.color,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ],
    );
  }
}

class _TripStep {
  final String emoji;
  final String title;
  final String description;
  const _TripStep(this.emoji, this.title, this.description);
}
