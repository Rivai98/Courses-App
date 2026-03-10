import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:e_learning_app/features/subscribed_courses/data/repo/subscribed_courses_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'subscribed_courses_state.dart';

class SubscribedCoursesCubit extends Cubit<SubscribedCoursesState> {
  SubscribedCoursesCubit(this.repo) : super(SubscribedCoursesInitial());

  final SubscribedCoursesRepo repo;

  Future<void> getSubscribedCourses(userId) async {
    emit(SubscribedCoursesLoading());
    try {
      final res = await repo.getSubscribedCourses(userId);
      res.fold(
        (error) {
          emit(SubscribedCoursesError(message: error));
        },
        (courses) {
          emit(SubscribedCoursesLoaded(courses: courses));
        },
      );
    } on Exception catch (e) {
      emit(SubscribedCoursesError(message: e.toString()));
    }
  }
}
