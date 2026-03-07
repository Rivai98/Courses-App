import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/networking/supabase_services.dart';
import 'package:e_learning_app/core/routing/app_router.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/features/auth/presentation/views/login_page.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseServices.init();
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
      initialRoute: AppRoutes.loginPage,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
