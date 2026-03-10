import 'package:e_learning_app/features/course_details/data/repo/enrollment_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'enrollment_state.dart';

class EnrollmentCubit extends Cubit<EnrollmentState> {
  EnrollmentCubit(this.enrollmentRepo) : super(EnrollmentInitial());

  final EnrollmentRepo enrollmentRepo;
  Future<void> enrollCourses(courseId, userId) async {
    emit(EnrollmentLoading());
    final res = await enrollmentRepo.enrollCourses(courseId, userId);

    res.fold(
      (error) {
        emit(EnrollmentErrorState(message: error));
      },
      (sucess) {
        emit(EnrollmentSuccessState());
      },
    );
  }

  Future<void> checkEnroll({
    required String courseId,
    required String userId,
  }) async {
    final res = await enrollmentRepo.checkEnroll(
      courseId: courseId,
      userId: userId,
    );
    res.fold(
      (error) {
        emit(EnrollmentErrorState(message: error));
      },
      (isEnrolled) {
        if (isEnrolled) {
          emit(AlreadyEnrolledState());
        } else {
          emit(NotEnrolledState());
        }
      },
    );
  }
}
