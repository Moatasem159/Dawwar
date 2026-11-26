import 'dart:convert';

import 'package:dawwar_app/features/auth/data/model/auth_tokens_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
abstract interface class AuthLocalDataSource {
  @factoryMethod
  const factory AuthLocalDataSource(FlutterSecureStorage storage) =
      AuthLocalDataSourceImpl;

  Future<AuthTokensModel?> readTokens();

  Future<void> writeTokens(AuthTokensModel tokens);

  Future<void> clear();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage _storage;

  static const String _authKey = 'auth_tokens';

  const AuthLocalDataSourceImpl(this._storage);

  @override
  Future<AuthTokensModel?> readTokens() async {
    try {
      final String? raw = await _storage.read(key: _authKey);
      if (raw == null) return null;
      return AuthTokensModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (error) {
      debugPrint('Could not read auth tokens: $error');
      await clear();
      return null;
    }
  }

  @override
  Future<void> writeTokens(AuthTokensModel tokens) =>
      _storage.write(key: _authKey, value: jsonEncode(tokens.toJson()));

  @override
  Future<void> clear() => _storage.delete(key: _authKey);
}