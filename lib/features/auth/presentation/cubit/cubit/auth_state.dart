part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class LoginLaoding extends AuthState {}

final class LoginLoaded extends AuthState {}

final class LoginError extends AuthState {
  LoginError({required this.errorMessage});
  final String errorMessage;
}

final class SignUpLaoding extends AuthState {}

final class SignUpLoaded extends AuthState {}

final class SignUpError extends AuthState {
  SignUpError({
    required this.errorMessage
  });
  final String errorMessage; 
  
}
