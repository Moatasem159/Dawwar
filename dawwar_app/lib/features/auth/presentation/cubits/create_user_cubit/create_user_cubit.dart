import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/features/auth/domain/entity/create_user_request.dart';
import 'package:dawwar_app/features/auth/domain/usecases/create_user_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'create_user_state.dart';

class CreateUserCubit extends Cubit<CreateUserState> {
  final CreateUserUsecase _createUserUsecase;

  new(this._createUserUsecase) : super(const CreateUserInitial());

  Future<void> createUser(CreateUserRequest createUserRequest) async {
    if (state is CreateUserLoading) return;
    emit(const CreateUserLoading());
    final ApiResult<EmptyResult> result = await _createUserUsecase(
      createUserRequest,
    );
    result.when(
      success: (_) => emit(const CreateUserSuccess()),
      failure: (error) => emit(CreateUserError(error.message)),
    );
  }
}