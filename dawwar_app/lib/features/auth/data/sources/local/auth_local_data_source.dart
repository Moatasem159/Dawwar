import 'dart:convert';

import 'package:dawwar_app/core/storage/shared_preferences_factory.dart';
import 'package:dawwar_app/features/auth/data/model/auth_tokens_model.dart';
import 'package:dawwar_app/features/auth/data/model/user_data_model.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
abstract interface class AuthLocalDataSource {
  @factoryMethod
  const factory AuthLocalDataSource(SharedPreferencesService storage) =
      AuthLocalDataSourceImpl;

  Future<AuthTokensModel?> readTokens();

  Future<void> cacheUser(UserDataModel user);

  Future<void> writeTokens(AuthTokensModel tokens);

  UserDataModel? getCachedUser();

  Future<void> clear();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferencesService _storage;

  static const String _authKey = 'auth_tokens';
  static const String _userKey = 'user_credential';

  const AuthLocalDataSourceImpl(this._storage);

  @override
  Future<AuthTokensModel?> readTokens() async {
    try {
      final String? raw = await _storage.getSecuredString(_authKey);
      if (raw == null) return null;
      return AuthTokensModel.fromJson(jsonDecode(raw));
    } catch (error) {
      debugPrint('Could not read auth tokens: $error');
      await clear();
      return null;
    }
  }

  @override
  UserDataModel? getCachedUser() {
    try {
      final String? raw = _storage.getData(_userKey);
      if (raw == null) return null;
      return UserDataModel.fromJson(jsonDecode(raw));
    } catch (error) {
      debugPrint('Could not user credential: $error');
      return null;
    }
  }

  @override
  Future<void> writeTokens(AuthTokensModel tokens) =>
      _storage.setSecuredString(_authKey, jsonEncode(tokens.toJson()));

  @override
  Future<void> cacheUser(UserDataModel user) async {
    _storage.setData<String>(_userKey, jsonEncode(user.toJson()));
  }

  @override
  Future<void> clear() async {
    _storage.deleteSecuredString(_authKey);
    _storage.removeData(_userKey);
  }
}