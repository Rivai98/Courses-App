import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/features/layout_bottom_navigation_bar/presentation/layout_cubit/layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LayoutBottomNavigationBar extends StatelessWidget {
const   LayoutBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return LayoutCubit();
      },
      child: BlocBuilder<LayoutCubit, LayoutState>(
        builder: (context, state) {
          int currentoIndex = BlocProvider.of<LayoutCubit>(
            context,
          ).currentIndex;
          return Scaffold(
            body: context.read<LayoutCubit>().widgets[currentoIndex],
            bottomNavigationBar: ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: .circular(36.0),
                topLeft: .circular(36.0),
              ),
              child: BottomNavigationBar(
                items: [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.book),
                    label: "My Courses",
                  ),

                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: "profile",
                  ),
                ],
                currentIndex: currentoIndex,
                onTap: (index) => BlocProvider.of<LayoutCubit>(
                  context,
                ).selectPage(index: index),
                selectedItemColor: Colors.white,
                unselectedItemColor: Colors.grey.shade400,
                selectedIconTheme: IconThemeData(size: 28),
                unselectedIconTheme: IconThemeData(size: 24),
                selectedLabelStyle: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w500,
                ),
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppColors.primaryColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
