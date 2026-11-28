part of 'create_user_cubit.dart';

sealed class CreateUserState extends Equatable {
  const new();

  @override
  List<Object> get props => [];
}

final class CreateUserInitial extends CreateUserState {
  const new();
}
final class CreateUserLoading extends CreateUserState {
  const CreateUserLoading();
}
final class CreateUserSuccess extends CreateUserState {
  const new();
}
final class CreateUserError extends CreateUserState {
  final String message;

  const new(this.message);
  @override
  List<Object> get props => [message];
}