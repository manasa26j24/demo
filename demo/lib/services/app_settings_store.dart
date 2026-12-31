import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists minimal, non-sensitive local profile preferences and app settings.
/// No email, phone number, address, or account credentials are ever collected.
class AppSettingsStore extends ChangeNotifier {
  AppSettingsStore._();

  static final AppSettingsStore instance = AppSettingsStore._();

  static const String _displayNameKey = 'profile_display_name';
  static const String _largeTextKey = 'settings_large_text';
  static const String _showHomeTipKey = 'settings_show_home_tip';
  static const String _defaultDisplayName = 'Guest User';
  static const int maxNameLength = 30;

  String _displayName = _defaultDisplayName;
  bool _largeText = false;
  bool _showHomeTip = true;

  String get displayName =>
      _displayName.trim().isEmpty ? _defaultDisplayName : _displayName;
  bool get hasCustomName =>
      _displayName.trim().isNotEmpty &&
      _displayName.trim() != _defaultDisplayName;
  bool get largeText => _largeText;
  bool get showHomeTip => _showHomeTip;

  /// Loads saved preferences from device storage.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _displayName = prefs.getString(_displayNameKey) ?? _defaultDisplayName;
    _largeText = prefs.getBool(_largeTextKey) ?? false;
    _showHomeTip = prefs.getBool(_showHomeTipKey) ?? true;
    notifyListeners();
  }

  /// Updates the optional local-only display name (trimmed and length-capped).
  Future<void> setDisplayName(String value) async {
    final trimmed = value.trim();
    final safeValue = trimmed.isEmpty
        ? _defaultDisplayName
        : (trimmed.length > maxNameLength
            ? trimmed.substring(0, maxNameLength)
            : trimmed);
    _displayName = safeValue;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    if (safeValue == _defaultDisplayName) {
      await prefs.remove(_displayNameKey);
    } else {
      await prefs.setString(_displayNameKey, safeValue);
    }
  }

  /// Toggles larger readable text across the app.
  Future<void> setLargeText(bool enabled) async {
    _largeText = enabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_largeTextKey, enabled);
  }

  /// Toggles showing the daily Consumer Tip card on the Home screen.
  Future<void> setShowHomeTip(bool enabled) async {
    _showHomeTip = enabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_showHomeTipKey, enabled);
  }

  /// Resets all preferences back to their minimal defaults.
  Future<void> resetAll() async {
    _displayName = _defaultDisplayName;
    _largeText = false;
    _showHomeTip = true;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_displayNameKey);
    await prefs.remove(_largeTextKey);
    await prefs.remove(_showHomeTipKey);
  }

  /// Resets in-memory state for isolated tests.
  @visibleForTesting
  void resetForTest() {
    _displayName = _defaultDisplayName;
    _largeText = false;
    _showHomeTip = true;
  }
}
