import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists completed guides locally so learning progress is restored
/// across app restarts.
class ProgressStore extends ChangeNotifier {
  ProgressStore._();

  static final ProgressStore instance = ProgressStore._();

  static const String _completedGuidesKey = 'completed_guide_ids';

  /// All trackable guide and learning-topic IDs in the app.
  static const List<String> trackableGuideIds = [
    'complaint-guide',
    'return-defective',
    'hidden-fees',
    'online-safety',
    'return-policy',
    'warranties',
    'advertising',
    'official-resources',
  ];

  final Set<String> _completedGuideIds = <String>{};

  Set<String> get completedGuideIds => Set.unmodifiable(_completedGuideIds);
  int get completedGuidesCount => _completedGuideIds.length;
  int get totalGuides => trackableGuideIds.length;

  bool isGuideCompleted(String guideId) => _completedGuideIds.contains(guideId);

  /// Loads completed guide IDs from device storage.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _completedGuideIds
      ..clear()
      ..addAll(prefs.getStringList(_completedGuidesKey) ?? const <String>[]);
    notifyListeners();
  }

  /// Toggles completion for a guide and persists the updated set.
  Future<bool> toggleGuideCompleted(String guideId) async {
    final completed = _completedGuideIds.add(guideId);
    if (!completed) {
      _completedGuideIds.remove(guideId);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _completedGuidesKey,
      _completedGuideIds.toList()..sort(),
    );
    return completed;
  }

  /// Clears all saved guide completion records.
  Future<void> clearAll() async {
    _completedGuideIds.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_completedGuidesKey);
  }

  /// Resets in-memory state for isolated tests.
  @visibleForTesting
  void resetForTest() {
    _completedGuideIds.clear();
    notifyListeners();
  }
}
