import 'package:e_learning_app/core/bloc_observer.dart';
import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/networking/supabase_services.dart';
import 'package:e_learning_app/core/routing/app_router.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseServices.init();

  Bloc.observer = SimpleBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'School App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: AppColors.primaryColor),
      ),
      initialRoute: AppRoutes.signUpPage,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
