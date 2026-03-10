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

  // ===== App Bar & Screen Titles =====
  static const TextStyle screenTitle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: Color(0xff153c62),
  );

  static const TextStyle pageTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.secondaryColor,
  );

  // ===== Section Headings =====
  static const TextStyle sectionHeading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Color(0xff153c62),
  );

  // ===== Prices =====
  static const TextStyle priceText = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.green,
  );

  // ===== Body Text =====
  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    height: 1.5,
    color: Colors.black87,
  );
}
