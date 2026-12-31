import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists best quiz scores and latest attempt results locally.
class QuizScoreStore extends ChangeNotifier {
  QuizScoreStore._();

  static final QuizScoreStore instance = QuizScoreStore._();

  static const String _bestPrefix = 'quiz_best_';
  static const String _lastPrefix = 'quiz_last_';

  final Map<String, int> _bestScores = <String, int>{};
  final Map<String, int> _lastScores = <String, int>{};

  int? bestScore(String quizId) => _bestScores[quizId];
  int? lastScore(String quizId) => _lastScores[quizId];

  /// Loads stored quiz scores from device preferences.
  Future<void> load(Iterable<String> quizIds) async {
    final prefs = await SharedPreferences.getInstance();
    _bestScores.clear();
    _lastScores.clear();
    for (final id in quizIds) {
      final best = prefs.getInt('$_bestPrefix$id');
      final last = prefs.getInt('$_lastPrefix$id');
      if (best != null) _bestScores[id] = best;
      if (last != null) _lastScores[id] = last;
    }
    notifyListeners();
  }

  /// Records a completed full-quiz score locally and updates best score.
  Future<void> recordScore(String quizId, int score) async {
    _lastScores[quizId] = score;
    final previous = _bestScores[quizId];
    final isNewBest = previous == null || score > previous;
    if (isNewBest) {
      _bestScores[quizId] = score;
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$_lastPrefix$quizId', score);
    if (isNewBest) {
      await prefs.setInt('$_bestPrefix$quizId', score);
    }
  }

  /// Clears all persisted quiz scores from memory and local storage.
  Future<void> clearAll(Iterable<String> quizIds) async {
    _bestScores.clear();
    _lastScores.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    for (final id in quizIds) {
      await prefs.remove('$_bestPrefix$id');
      await prefs.remove('$_lastPrefix$id');
    }
  }

  /// Resets in-memory state for isolated tests.
  @visibleForTesting
  void resetForTest() {
    _bestScores.clear();
    _lastScores.clear();
    notifyListeners();
  }
}
