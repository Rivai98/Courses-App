part of 'enrollment_cubit.dart';

@immutable
sealed class EnrollmentState {}

final class EnrollmentInitial extends EnrollmentState {}

final class EnrollmentLoading extends EnrollmentState {}

final class EnrollmentSuccessState extends EnrollmentState {}

final class EnrollmentErrorState extends EnrollmentState {
  EnrollmentErrorState({
    required this.message
  });
  final String message; 
  
}


final class AlreadyEnrolledState extends EnrollmentState{ }

final class NotEnrolledState extends EnrollmentState{} 