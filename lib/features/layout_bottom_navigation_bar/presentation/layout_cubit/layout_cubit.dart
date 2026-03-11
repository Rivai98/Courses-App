import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
import 'package:e_learning_app/features/home/presentation/views/home_cubit/home_cubit.dart';
import 'package:e_learning_app/features/home/presentation/views/home_page.dart';
import 'package:e_learning_app/features/profile/presentation/views/profile_page.dart';
import 'package:e_learning_app/features/subscribed_courses/presentation/views/subscribed_courses.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'layout_state.dart';

class LayoutCubit extends Cubit<LayoutState> {
  LayoutCubit() : super(IntialIndexBottomNavBar());

  int currentIndex = 0;

  List<Widget> widgets = [
    BlocProvider(
      create: (context) {
        final cubit = HomeCubit(HomeRepo());
        cubit.getCourses();

        return cubit;
      },
      child: HomePage(),
    ),
    const MyCourses(),
    const ProfilePage(),
  ];

  void selectPage({required int index}) {
    currentIndex = index;
    emit(ChangeIndexBottomNavBar());
  }
}
