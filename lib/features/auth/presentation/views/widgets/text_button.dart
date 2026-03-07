import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  final String routName;
  final String text;
  const CustomTextButton({
    super.key,
    required this.routName,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Don't have an account?"),
          const SizedBox(width: 5.0),
          InkWell(
            onTap: () => Navigator.pushNamed(context, routName),
            child: Text(
              text,
              style: TextStyles.labelTextStyle(context).copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
