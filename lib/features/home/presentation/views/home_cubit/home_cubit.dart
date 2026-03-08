import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:e_learning_app/features/home/data/models/user_model.dart';
import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.homeRepo) : super(HomeInitial());

  final HomeRepo homeRepo;

  Future<void> getCourses() async {
    emit(HomeLoading());
    try {
      final res = await homeRepo.getCourses();
      res.fold(
        (error) {
          emit(HomeError(message: error));
        },
        (courses) {
          emit(HomeLoaded(courses: courses));
        },
      );
    } on Exception catch (e) {
      emit(HomeError(message: e.toString()));
    }
  }

  Future<void> getUserDetails() async {
    final res = await homeRepo.getUserDetails();

    res.fold(
      (error) {
        emit(HomeError(message: error));
      },
      (user) {
        emit(UserNameLoaded(user: user));
      },
    );
  }
}
