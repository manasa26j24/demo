import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists bookmarked consumer rights and guides locally via SharedPreferences.
class BookmarkStore extends ChangeNotifier {
  BookmarkStore._();

  static final BookmarkStore instance = BookmarkStore._();

  static const String _rightsKey = 'bookmarked_right_ids';
  static const String _guidesKey = 'bookmarked_guide_ids';

  final Set<String> _rightIds = <String>{};
  final Set<String> _guideIds = <String>{};
  bool _loaded = false;

  Set<String> get rightIds => Set.unmodifiable(_rightIds);
  Set<String> get guideIds => Set.unmodifiable(_guideIds);
  int get totalCount => _rightIds.length + _guideIds.length;
  bool get isLoaded => _loaded;

  bool isRightBookmarked(String id) => _rightIds.contains(id);
  bool isGuideBookmarked(String id) => _guideIds.contains(id);

  /// Loads saved bookmarks from device storage.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _rightIds
      ..clear()
      ..addAll(prefs.getStringList(_rightsKey) ?? const <String>[]);
    _guideIds
      ..clear()
      ..addAll(prefs.getStringList(_guidesKey) ?? const <String>[]);
    _loaded = true;
    notifyListeners();
  }

  /// Toggles a consumer right bookmark and returns its new saved state.
  Future<bool> toggleRight(String id) async {
    final added = _rightIds.add(id);
    if (!added) {
      _rightIds.remove(id);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_rightsKey, _rightIds.toList()..sort());
    return added;
  }

  /// Toggles a guide or topic bookmark and returns its new saved state.
  Future<bool> toggleGuide(String id) async {
    final added = _guideIds.add(id);
    if (!added) {
      _guideIds.remove(id);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_guidesKey, _guideIds.toList()..sort());
    return added;
  }

  /// Removes all saved bookmarks from memory and local storage.
  Future<void> clearAll() async {
    _rightIds.clear();
    _guideIds.clear();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_rightsKey);
    await prefs.remove(_guidesKey);
  }

  /// Resets in-memory state for isolated widget/unit tests.
  @visibleForTesting
  void resetForTest() {
    _rightIds.clear();
    _guideIds.clear();
    _loaded = false;
    notifyListeners();
  }
}
