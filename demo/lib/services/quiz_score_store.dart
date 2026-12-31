import 'package:flutter/foundation.dart';

import 'local_storage_service.dart';

/// Persists best quiz scores and latest attempt results locally with validation
/// and safe storage error handling.
class QuizScoreStore extends ChangeNotifier {
  QuizScoreStore._();

  static final QuizScoreStore instance = QuizScoreStore._();

  static const String _bestPrefix = 'quiz_best_';
  static const String _lastPrefix = 'quiz_last_';

  final Map<String, int> _bestScores = <String, int>{};
  final Map<String, int> _lastScores = <String, int>{};

  int? bestScore(String quizId) => _bestScores[quizId];
  int? lastScore(String quizId) => _lastScores[quizId];

  /// Loads and validates stored quiz scores from local storage.
  Future<void> load(Iterable<String> quizIds) async {
    final storage = LocalStorageService.instance;
    _bestScores.clear();
    _lastScores.clear();
    for (final id in quizIds) {
      final best = await storage.readInt('$_bestPrefix$id');
      final last = await storage.readInt('$_lastPrefix$id');
      if (best != null && best >= 0) _bestScores[id] = best;
      if (last != null && last >= 0) _lastScores[id] = last;
    }
    notifyListeners();
  }

  /// Records a completed full-quiz score locally and updates best score.
  Future<void> recordScore(String quizId, int score) async {
    final safeScore = score < 0 ? 0 : score;
    _lastScores[quizId] = safeScore;
    final previous = _bestScores[quizId];
    final isNewBest = previous == null || safeScore > previous;
    if (isNewBest) {
      _bestScores[quizId] = safeScore;
    }
    notifyListeners();

    final storage = LocalStorageService.instance;
    await storage.writeInt('$_lastPrefix$quizId', safeScore);
    if (isNewBest) {
      await storage.writeInt('$_bestPrefix$quizId', safeScore);
    }
  }

  /// Clears all persisted quiz scores from memory and local storage.
  Future<void> clearAll(Iterable<String> quizIds) async {
    _bestScores.clear();
    _lastScores.clear();
    notifyListeners();
    final storage = LocalStorageService.instance;
    for (final id in quizIds) {
      await storage.remove('$_bestPrefix$id');
      await storage.remove('$_lastPrefix$id');
    }
  }

  /// Resets in-memory state for isolated tests.
  @visibleForTesting
  void resetForTest() {
    _bestScores.clear();
    _lastScores.clear();
  }
}
