import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
import 'package:e_learning_app/features/home/presentation/views/home_cubit/home_cubit.dart';
import 'package:e_learning_app/features/home/presentation/views/home_page.dart';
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
        cubit.getUserDetails();
        return cubit;
      },
      child: HomePage(),
    ),
    Center(child: Text("Course")),
    Center(child: Text("Profile")),
  ];

  void selectPage({required int index}) {
    currentIndex = index;
    emit(ChangeIndexBottomNavBar());
  }
}
