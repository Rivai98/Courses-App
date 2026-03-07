import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final String text;
  const HeaderWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.sizeOf(context).height * .25,
      decoration: const BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("School", style: TextStyles.heading1(context)),
          const SizedBox(height: 8),

          Text(
            text,
            style: TextStyles.heading1(
              context,
            ).copyWith(color: Colors.white, fontSize: 20),
          ),
        ],
      ),
    );
  }
}
