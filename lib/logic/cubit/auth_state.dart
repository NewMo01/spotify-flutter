part of 'auth_cubit.dart';

@immutable
sealed class AuthCubitState {}

final class AuthCubitInitState extends AuthCubitState {}

final class AuthCubitCheckingState extends AuthCubitState {}

final class AuthCubitUserSignedState extends AuthCubitState {
  final CurrentUser user;

  AuthCubitUserSignedState({required this.user});
}

final class AuthCubitFailedState extends AuthCubitState {
  final String msg;

  AuthCubitFailedState({required this.msg});
}
