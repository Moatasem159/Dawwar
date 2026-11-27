import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/features/auth/domain/entity/create_user_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/user_data.dart';
import 'package:dawwar_app/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CreateUserUsecase {
  final AuthRepository _authRepository;

  const CreateUserUsecase(this._authRepository);

  Future<ApiResult<UserData>> call(CreateUserRequest createUserRequest) async =>
      await _authRepository.createUser(createUserRequest);
}