part of 'subscribed_courses_cubit.dart';

sealed class SubscribedCoursesState {}

final class SubscribedCoursesInitial extends SubscribedCoursesState {}

final class SubscribedCoursesLoading extends SubscribedCoursesState {}

final class SubscribedCoursesLoaded extends SubscribedCoursesState {
  SubscribedCoursesLoaded({required this.courses});
  final List<CourseModel> courses;
}

final class SubscribedCoursesError extends SubscribedCoursesState {
  SubscribedCoursesError({required this.message});
  final String message;
}
