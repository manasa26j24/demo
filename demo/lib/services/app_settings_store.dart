import 'package:flutter/foundation.dart';

import 'local_storage_service.dart';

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

  /// Loads saved preferences safely from device storage.
  Future<void> load() async {
    final storage = LocalStorageService.instance;
    final storedName = await storage.readString(_displayNameKey);
    _displayName = (storedName == null || storedName.trim().isEmpty)
        ? _defaultDisplayName
        : (storedName.trim().length > maxNameLength
            ? storedName.trim().substring(0, maxNameLength)
            : storedName.trim());
    _largeText = await storage.readBool(_largeTextKey, fallback: false);
    _showHomeTip = await storage.readBool(_showHomeTipKey, fallback: true);
    notifyListeners();
  }

  /// Updates the optional local-only display name; returns true if persisted.
  Future<bool> setDisplayName(String value) async {
    final trimmed = value.trim();
    final safeValue = trimmed.trim().isEmpty
        ? _defaultDisplayName
        : (trimmed.length > maxNameLength
            ? trimmed.substring(0, maxNameLength)
            : trimmed);
    _displayName = safeValue;
    notifyListeners();
    final storage = LocalStorageService.instance;
    if (safeValue == _defaultDisplayName) {
      return storage.remove(_displayNameKey);
    }
    return storage.writeString(_displayNameKey, safeValue);
  }

  /// Toggles larger readable text across the app; returns true if persisted.
  Future<bool> setLargeText(bool enabled) async {
    _largeText = enabled;
    notifyListeners();
    return LocalStorageService.instance.writeBool(_largeTextKey, enabled);
  }

  /// Toggles showing the daily Consumer Tip card; returns true if persisted.
  Future<bool> setShowHomeTip(bool enabled) async {
    _showHomeTip = enabled;
    notifyListeners();
    return LocalStorageService.instance.writeBool(_showHomeTipKey, enabled);
  }

  /// Resets all preferences back to their minimal defaults.
  Future<void> resetAll() async {
    _displayName = _defaultDisplayName;
    _largeText = false;
    _showHomeTip = true;
    notifyListeners();
    final storage = LocalStorageService.instance;
    await storage.remove(_displayNameKey);
    await storage.remove(_largeTextKey);
    await storage.remove(_showHomeTipKey);
  }

  /// Resets in-memory state for isolated tests.
  @visibleForTesting
  void resetForTest() {
    _displayName = _defaultDisplayName;
    _largeText = false;
    _showHomeTip = true;
  }
}
