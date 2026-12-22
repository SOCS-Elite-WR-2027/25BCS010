import 'package:flutter/foundation.dart';
import '../data/countries.dart';
import '../models/country.dart';

class AppState extends ChangeNotifier {
  final Set<String> _visited = {};
  final Set<String> _stampIds = {};
  final Set<String> _favoriteIds = {};
  int _quizScore = 0;
  int _quizTotal = 0;

  List<Country> get countries => kCountries;
  Set<String> get visited => _visited;
  Set<String> get stampIds => _stampIds;
  Set<String> get favoriteIds => _favoriteIds;
  int get quizScore => _quizScore;
  int get quizTotal => _quizTotal;

  int get visitedCount => _visited.length;
  int get stampCount => _stampIds.length;

  bool isVisited(String id) => _visited.contains(id);
  bool hasStamp(String id) => _stampIds.contains(id);
  bool isFavorite(String id) => _favoriteIds.contains(id);

  String get explorerRank {
    final n = _visited.length;
    if (n >= 10) return 'World Explorer';
    if (n >= 7) return 'Globe Trotter';
    if (n >= 4) return 'Trailblazer';
    if (n >= 1) return 'New Explorer';
    return 'Beginner';
  }

  void visitCountry(String id) {
    if (_visited.add(id)) {
      _stampIds.add(id);
      notifyListeners();
    }
  }

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  void recordQuizAnswer({required bool correct}) {
    _quizTotal++;
    if (correct) _quizScore++;
    notifyListeners();
  }

  void resetQuiz() {
    _quizScore = 0;
    _quizTotal = 0;
    notifyListeners();
  }

  Country? byId(String id) {
    try {
      return kCountries.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState notifier,
    required super.child,
  }) : super(notifier: notifier);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in context');
    return scope!.notifier!;
  }

  static AppState read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in context');
    return scope!.notifier!;
  }
}
