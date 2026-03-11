part of 'profile_cubit.dart';

sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

final class ProfileLoading extends ProfileState {}

final class ProfileLoaded extends ProfileState {
  ProfileLoaded({
    required this.userName,
    required this.userEmail,
    required this.isPremium,
  });

  final String userName;
  final String userEmail;
  final bool isPremium;
}

final class ProfileError extends ProfileState {
  ProfileError({required this.message});
  final String message;
}

final class LogoutLoading extends ProfileState {}

final class LogoutSuccess extends ProfileState {}

final class LogoutError extends ProfileState {
  LogoutError({required this.message});
  final String message;
}
