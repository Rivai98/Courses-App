import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/widgets/custom_button.dart';
import 'package:e_learning_app/core/widgets/cutom_text_form_field.dart';
import 'package:e_learning_app/features/auth/presentation/cubit/cubit/auth_cubit.dart';
import 'package:e_learning_app/features/auth/presentation/views/widgets/header_widget.dart';
import 'package:e_learning_app/features/auth/presentation/views/widgets/text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final GlobalKey<FormState> _signUpFormKey = GlobalKey<FormState>();
  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is SignUpError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
              } else if (state is SignUpLoaded) {
                Navigator.of(context).pushNamed(AppRoutes.homePage);
              }
            },
            builder: (context, state) {
              return Form(
                key: _signUpFormKey,
                child: Column(
                  children: [
                    HeaderWidget(text: "Sign up"),
                    const SizedBox(height: 40),

                    CutomTextFormField(
                      controller: nameController,
                      hintText: "Enter your full name",
                      labelText: "Full Name",
                      prefixIcon: Icons.person_outline,
                      isPassword: false,
                      obsecureText: false,
                      validator: (value) {},
                    ),
                    const SizedBox(height: 20),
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
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return "please enter more characters";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 40),
                    state is SignUpLaoding
                        ? CircularProgressIndicator.adaptive()
                        : CustomButton(
                            text: "Sign Up",
                            onPressed: () {
                              if (_signUpFormKey.currentState!.validate()) {
                                BlocProvider.of<AuthCubit>(context).signUp(
                                  email: emailController.text.trim(),
                                  password: passwordController.text.trim(),
                                  name: nameController.text.trim(),
                                );
                              }
                            },
                          ),
                    const SizedBox(height: 40),
                    CustomTextButton(
                      routName: AppRoutes.loginPage,
                      text: "Login",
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
