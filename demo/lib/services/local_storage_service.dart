import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Safe wrapper around SharedPreferences that prevents storage failures or
/// corrupted entries from crashing the app and tracks the latest error.
class LocalStorageService extends ChangeNotifier {
  LocalStorageService._();

  static final LocalStorageService instance = LocalStorageService._();

  Future<SharedPreferences> Function() _provider =
      SharedPreferences.getInstance;
  String? _lastError;

  String? get lastError => _lastError;
  bool get hasError => _lastError != null;

  void _setError(String message, Object error) {
    _lastError = message;
    debugPrint('LocalStorageService error: $message ($error)');
    notifyListeners();
  }

  void clearError() {
    if (_lastError == null) return;
    _lastError = null;
    notifyListeners();
  }

  Future<SharedPreferences?> _getPrefs(String operation) async {
    try {
      return await _provider();
    } catch (error) {
      _setError('Unable to access local storage while $operation.', error);
      return null;
    }
  }

  /// Reads a sanitized list of non-empty string IDs.
  Future<List<String>> readStringList(String key) async {
    final prefs = await _getPrefs('loading saved data');
    if (prefs == null) return const <String>[];
    try {
      final raw = prefs.getStringList(key);
      if (raw == null) return const <String>[];
      return raw.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    } catch (error) {
      _setError('Some saved items could not be restored.', error);
      return const <String>[];
    }
  }

  /// Saves a string list; returns true if persisted successfully.
  Future<bool> writeStringList(String key, List<String> values) async {
    final prefs = await _getPrefs('saving data');
    if (prefs == null) return false;
    try {
      final ok = await prefs.setStringList(key, values);
      if (!ok) {
        _setError('Could not save data to local storage.', 'write returned false');
      }
      return ok;
    } catch (error) {
      _setError('Could not save data to local storage.', error);
      return false;
    }
  }

  /// Reads an integer safely, returning null on missing or invalid types.
  Future<int?> readInt(String key) async {
    final prefs = await _getPrefs('loading saved scores');
    if (prefs == null) return null;
    try {
      return prefs.getInt(key);
    } catch (error) {
      _setError('Some saved quiz scores could not be restored.', error);
      return null;
    }
  }

  /// Saves an integer; returns true if persisted successfully.
  Future<bool> writeInt(String key, int value) async {
    final prefs = await _getPrefs('saving quiz score');
    if (prefs == null) return false;
    try {
      final ok = await prefs.setInt(key, value);
      if (!ok) {
        _setError('Could not save quiz score locally.', 'write returned false');
      }
      return ok;
    } catch (error) {
      _setError('Could not save quiz score locally.', error);
      return false;
    }
  }

  /// Reads a boolean safely, returning [fallback] on missing or invalid types.
  Future<bool> readBool(String key, {required bool fallback}) async {
    final prefs = await _getPrefs('loading settings');
    if (prefs == null) return fallback;
    try {
      return prefs.getBool(key) ?? fallback;
    } catch (error) {
      _setError('Some app settings could not be restored.', error);
      return fallback;
    }
  }

  /// Saves a boolean; returns true if persisted successfully.
  Future<bool> writeBool(String key, bool value) async {
    final prefs = await _getPrefs('saving settings');
    if (prefs == null) return false;
    try {
      final ok = await prefs.setBool(key, value);
      if (!ok) {
        _setError('Could not save app setting locally.', 'write returned false');
      }
      return ok;
    } catch (error) {
      _setError('Could not save app setting locally.', error);
      return false;
    }
  }

  /// Reads a string safely, returning null on missing or invalid types.
  Future<String?> readString(String key) async {
    final prefs = await _getPrefs('loading profile');
    if (prefs == null) return null;
    try {
      return prefs.getString(key);
    } catch (error) {
      _setError('Could not restore profile preference.', error);
      return null;
    }
  }

  /// Saves a string; returns true if persisted successfully.
  Future<bool> writeString(String key, String value) async {
    final prefs = await _getPrefs('saving profile');
    if (prefs == null) return false;
    try {
      final ok = await prefs.setString(key, value);
      if (!ok) {
        _setError('Could not save profile preference.', 'write returned false');
      }
      return ok;
    } catch (error) {
      _setError('Could not save profile preference.', error);
      return false;
    }
  }

  /// Removes a key safely; returns true if deleted successfully.
  Future<bool> remove(String key) async {
    final prefs = await _getPrefs('clearing saved data');
    if (prefs == null) return false;
    try {
      return await prefs.remove(key);
    } catch (error) {
      _setError('Could not clear some local data.', error);
      return false;
    }
  }

  /// Overrides the SharedPreferences provider for isolated error testing.
  @visibleForTesting
  void setProviderForTest(Future<SharedPreferences> Function() provider) {
    _provider = provider;
  }

  /// Restores default provider and clears errors for isolated tests.
  @visibleForTesting
  void resetForTest() {
    _provider = SharedPreferences.getInstance;
    _lastError = null;
  }
}
