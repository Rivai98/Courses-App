import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:e_learning_app/core/widgets/custom_button.dart';
import 'package:e_learning_app/core/widgets/cutom_text_form_field.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/cubit/auth_cubit.dart';
import 'package:e_learning_app/features/auth/presentation/views/widgets/header_widget.dart';
import 'package:e_learning_app/features/auth/presentation/views/widgets/text_button.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is LoginError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
              } else if (state is LoginLoaded) {
                Navigator.of(context).pushNamed(AppRoutes.homePage);
              }
            },
            builder: (context, state) {
              return Form(
                key: _loginFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    HeaderWidget(text: "Login"),
                    const SizedBox(height: 40),
                    CutomTextFormField(
                      labelText: "Email",
                      hintText: "Enter your email",
                      controller: emailController,
                      prefixIcon: Icons.email_outlined,
                      obsecureText: false,
                      isPassword: false,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!value.contains("@")) {
                          return "please enter a valid email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CutomTextFormField(
                      labelText: "Password",
                      hintText: "Enter your password",
                      controller: passwordController,
                      prefixIcon: Icons.lock_outline,
                      isPassword: true,
                      obsecureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'please enter your password';
                        }
                        if (value.length < 6) {
                          return "please enter more characters";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                          onTap: () {
                            // Handle forget password logic here
                          },
                          child: Text(
                            "Forget Password?",
                            style: TextStyles.labelTextStyle(context).copyWith(
                              fontWeight: FontWeight.w300,
                              fontSize: 14.0,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    state is LoginLaoding
                        ? Center(child: CircularProgressIndicator.adaptive())
                        : CustomButton(
                            text: "Login",
                            onPressed: () {
                              if (_loginFormKey.currentState!.validate()) {
                                BlocProvider.of<AuthCubit>(context).signIn(
                                  password: passwordController.text.trim(),
                                  email: emailController.text.trim(),
                                ); 
                              }
                            },
                          ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Divider(
                          indent: 50,
                          color: Colors.black,
                          thickness: 1,
                        ),
                        Text(
                          "or continue with",
                          style: TextStyles.labelTextStyle(context),
                        ),
                        const Divider(
                          thickness: 1,
                          indent: 50,
                          color: Colors.black,
                        ),
                      ],
                    ),

                    const SizedBox(height: 50),

                    CustomTextButton(
                      routName: AppRoutes.signUpPage,
                      text: "Sign up",
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
