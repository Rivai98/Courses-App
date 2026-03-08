import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:e_learning_app/core/widgets/cutom_text_form_field.dart';
import 'package:e_learning_app/features/home/presentation/views/home_cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HeaderHomeWidget extends StatelessWidget {
  const HeaderHomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      width: double.infinity,
      height: size.height * 0.23,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: .circular(20.0),
          bottomRight: .circular(20.0),
        ),
        color: AppColors.primaryColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeError) {
                  return Text(state.message);
                }
                if (state is UserNameLoaded) {
                  return Text(
                    "Hi ${state.user.name}",
                    style: TextStyles.labelTextStyle(
                      context,
                    ).copyWith(color: AppColors.secondaryColor),
                  );
                }
                return Text(
                  "Hi, User",
                  style: TextStyles.labelTextStyle(
                    context,
                  ).copyWith(color: AppColors.secondaryColor),
                );
              },
            ),
            Text(
              "Welcome to School App ",
              style: TextStyles.labelTextStyle(
                context,
              ).copyWith(color: AppColors.secondaryColor),
            ),
            CutomTextFormField(
              color: AppColors.secondaryColor,
              hintText: "what are you looking for?",
              isPassword: false,
              obsecureText: false,
              labelText: "",
              prefixIcon: Icons.search,
              controller: TextEditingController(),
              validator: (value) {},
            ),
          ],
        ),
      ),
    );
  }
}
