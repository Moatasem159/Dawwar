import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A factory class that provides SharedPreferences and Secure Storage instances.
@module
abstract class SharedPreferencesFactory {
  @lazySingleton
  @preResolve
  Future<SharedPreferences> get instance => SharedPreferences.getInstance();

  @lazySingleton
  FlutterSecureStorage get secureStorageInstance =>
      const FlutterSecureStorage();
}

/// A service class that handles both SharedPreferences and Secure Storage operations.
@injectable
class SharedPreferencesService {
  static const String _tag = 'SharedPreferencesService';

  final SharedPreferences _sharedPreferences;
  final FlutterSecureStorage _secureStorage;

  SharedPreferencesService(this._sharedPreferences, this._secureStorage);

  /// Saves a [value] with a [key] in SharedPreferences.
  /// Supports String, int, bool, and double types.
  Future<bool> setData<T>(String key, T value) async {
    try {
      if (value is String) {
        return await _sharedPreferences.setString(key, value);
      } else if (value is int) {
        return await _sharedPreferences.setInt(key, value);
      } else if (value is bool) {
        return await _sharedPreferences.setBool(key, value);
      } else if (value is double) {
        return await _sharedPreferences.setDouble(key, value);
      } else if (value is List<String>) {
        return await _sharedPreferences.setStringList(key, value);
      } else {
        throw ArgumentError('Unsupported type: ${T.toString()}');
      }
    } catch (e) {
      debugPrint('[$_tag] Error saving $key: $e');
      return false;
    }
  }

  /// Gets a value of type [T] from SharedPreferences with given [key].
  /// Returns [defaultValue] if key doesn't exist.
  T getData<T>(String key) {
    dynamic value;
    if (T == String) {
      value = _sharedPreferences.getString(key) ?? "";
    } else if (T == int) {
      value = _sharedPreferences.getInt(key) ?? 0;
    } else if (T == bool) {
      value = _sharedPreferences.getBool(key) ?? false;
    } else if (T == double) {
      value = _sharedPreferences.getDouble(key) ?? 0.0;
    } else if (T == List<String>) {
      value = _sharedPreferences.getStringList(key) ?? <String>[];
    } else {
      throw ArgumentError('Unsupported type: ${T.toString()}');
    }
    return value as T;
  }


  /// Removes a value from SharedPreferences with given [key].
  Future<bool> removeData(String key) async {
    try {
      return await _sharedPreferences.remove(key);
    } catch (e) {
      debugPrint('[$_tag] Error removing $key: $e');
      return false;
    }
  }

  /// Checks if a key exists in SharedPreferences
  bool containsKey(String key) {
    try {
      return _sharedPreferences.containsKey(key);
    } catch (e) {
      debugPrint('[$_tag] Error checking key $key: $e');
      return false;
    }
  }

  /// Removes all keys and values in the SharedPreferences
  Future<bool> clearAllData() async {
    try {
      return await _sharedPreferences.clear();
    } catch (e) {
      debugPrint('[$_tag] Error clearing all data: $e');
      return false;
    }
  }

  // Secure Storage Methods

  /// Saves a [value] with a [key] in the secure storage.
  Future<void> setSecuredString(String key, String value) async {
    try {
      await _secureStorage.write(key: key, value: value);
    } catch (e) {
      debugPrint('[$_tag] Error saving secure $key: $e');
      rethrow;
    }
  }

  /// Gets a String value from secure storage with given [key].
  /// Returns an empty string if key doesn't exist.
  Future<String> getSecuredString(String key) async {
    try {
      return await _secureStorage.read(key: key) ?? '';
    } catch (e) {
      debugPrint('[$_tag] Error reading secure $key: $e');
      return '';
    }
  }

  /// Deletes a value from secure storage with given [key].
  Future<void> deleteSecuredString(String key) async {
    try {
      await _secureStorage.delete(key: key);
    } catch (e) {
      debugPrint('[$_tag] Error deleting secure $key: $e');
      rethrow;
    }
  }

  /// Removes all keys and values from the secure storage
  Future<void> clearAllSecuredData() async {
    try {
      await _secureStorage.deleteAll();
    } catch (e) {
      debugPrint('[$_tag] Error clearing secure storage: $e');
      rethrow;
    }
  }

  /// Checks if a key exists in secure storage
  Future<bool> containsSecuredKey(String key) async {
    try {
      return await _secureStorage.containsKey(key: key);
    } catch (e) {
      debugPrint('[$_tag] Error checking secure key $key: $e');
      return false;
    }
  }
}