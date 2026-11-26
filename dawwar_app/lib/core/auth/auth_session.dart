import 'dart:async';

import 'package:dawwar_app/features/auth/data/model/auth_tokens_model.dart';
import 'package:dawwar_app/features/auth/data/sources/local/auth_local_data_source.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_tokens.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

@lazySingleton
class AuthSession extends ChangeNotifier {
  final AuthLocalDataSource _authLocalDataSource;
  final StreamController<void> _expiredController =
  StreamController<void>.broadcast();

  new(this._authLocalDataSource);
  AuthTokens? _tokens;
  AuthTokens? get tokens => _tokens;
  bool get isAuthenticated => _tokens != null;
  Stream<void> get onSessionExpired => _expiredController.stream;
  Future<void> restore() async {
    final AuthTokens? saved = await _authLocalDataSource.readTokens();
    if (saved == null || saved.isRefreshTokenExpired) {
      if (saved != null) await _authLocalDataSource.clear();
      _tokens = null;
    } else {
      _tokens = saved;
    }
  }
  Future<void> save(AuthTokens tokens) async {
    await _authLocalDataSource.writeTokens(tokens as AuthTokensModel);
    final bool wasAuthenticated = isAuthenticated;
    _tokens = tokens;
    if (!wasAuthenticated) notifyListeners();
  }
  Future<void> clear({bool expired = false}) async {
    await _authLocalDataSource.clear();
    if (!isAuthenticated) return;
    _tokens = null;
    if (expired) _expiredController.add(null);
    notifyListeners();
  }
}