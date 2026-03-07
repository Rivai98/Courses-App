import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/cubit/auth_cubit.dart';
import 'package:e_learning_app/features/auth/presentation/views/login_page.dart';
import 'package:e_learning_app/features/auth/presentation/views/signup_page.dart';
import 'package:e_learning_app/features/home/presentation/home_page.dart';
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

      case AppRoutes.homePage:
        return MaterialPageRoute(builder: (_) => HomePage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text("No route"))),
        );
    }
  }
}
