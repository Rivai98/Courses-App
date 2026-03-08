part of 'home_cubit.dart';

sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class HomeLoaded extends HomeState {
  HomeLoaded({required this.courses});
  final List<CourseModel> courses;
}

final class HomeError extends HomeState {
  HomeError({required this.message});
  final String message;
}

final class UserNameLoaded extends HomeState {
  UserNameLoaded({
    required this.user
  });
  final UserModel user; 
  
}
