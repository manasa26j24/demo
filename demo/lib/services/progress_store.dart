import 'package:flutter/foundation.dart';

import 'local_storage_service.dart';

/// Persists completed guides locally so learning progress is restored safely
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

  /// Loads and validates completed guide IDs from device storage.
  Future<void> load() async {
    final saved = await LocalStorageService.instance
        .readStringList(_completedGuidesKey);
    final validIds = trackableGuideIds.toSet();
    _completedGuideIds
      ..clear()
      ..addAll(saved.where(validIds.contains));
    notifyListeners();
  }

  /// Toggles completion for a guide and returns `(isCompleted, persisted)`.
  Future<(bool, bool)> toggleGuideCompletedWithStatus(String guideId) async {
    final completed = _completedGuideIds.add(guideId);
    if (!completed) {
      _completedGuideIds.remove(guideId);
    }
    notifyListeners();
    final persisted = await LocalStorageService.instance.writeStringList(
      _completedGuidesKey,
      _completedGuideIds.toList()..sort(),
    );
    return (completed, persisted);
  }

  /// Toggles completion for a guide and persists the updated set safely.
  Future<bool> toggleGuideCompleted(String guideId) async {
    final (completed, _) = await toggleGuideCompletedWithStatus(guideId);
    return completed;
  }

  /// Clears all saved guide completion records.
  Future<void> clearAll() async {
    _completedGuideIds.clear();
    notifyListeners();
    await LocalStorageService.instance.remove(_completedGuidesKey);
  }

  /// Resets in-memory state for isolated tests.
  @visibleForTesting
  void resetForTest() {
    _completedGuideIds.clear();
  }
}
