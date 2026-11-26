import 'package:dawwar_app/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LogoutUsecase {
  final AuthRepository _authRepository;

  const LogoutUsecase(this._authRepository);

  Future<void> call() => _authRepository.logout();
}