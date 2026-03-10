import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/cubit/auth_cubit.dart';
import 'package:e_learning_app/features/auth/presentation/views/login_page.dart';
import 'package:e_learning_app/features/auth/presentation/views/signup_page.dart';
import 'package:e_learning_app/features/course_details/data/repo/enrollment_repo.dart';
import 'package:e_learning_app/features/course_details/presentation/cubit/enrollment_cubit.dart';
import 'package:e_learning_app/features/course_details/presentation/views/course_details.dart';
import 'package:e_learning_app/features/course_videos/presentation/views/course_video.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';

import 'package:e_learning_app/features/layout_bottom_navigation_bar/presentation/views/layout_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.loginPage:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AuthCubit(AuthRepo()),
            child: LoginPage(),
          ),
        );

      case AppRoutes.signUpPage:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AuthCubit(AuthRepo()),
            child: SignUpPage(),
          ),
        );
      case AppRoutes.courseDetails:
        final courseItem = settings.arguments as CourseModel;
        return MaterialPageRoute(
          builder: (_) {
            return BlocProvider(
              create: (context) {
                final cubit = EnrollmentCubit(EnrollmentRepo());
                cubit.checkEnroll(
                  courseId: courseItem.id,
                  userId: Supabase.instance.client.auth.currentUser!.id,
                );
                return cubit;
              },
              child: CourseDetails(course: courseItem),
            );
          },
        );

      case AppRoutes.coursesVideos:
        final courseItem = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) {
            return CourseVideos(courseId: courseItem);
          },
        );

      case AppRoutes.homePage:
        return MaterialPageRoute(builder: (_) => LayoutBottomNavigationBar());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text("No route"))),
        );
    }
  }
}
