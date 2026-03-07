import 'dart:ui';

import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class TextStyles {
  static TextStyle heading1(BuildContext context) {
    return TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w600,
      color: AppColors.amberColor,
    );
  }

  static TextStyle labelTextStyle(BuildContext context) {
    return TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: Colors.black,
    );
  }
}
