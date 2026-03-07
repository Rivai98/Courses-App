import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:e_learning_app/core/widgets/cutom_text_form_field.dart';
import 'package:e_learning_app/features/home/presentation/views/widgets/header_home_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            HeaderHomeWidget(),
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
              ),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, indext) {
                return Container(
                  child: Column(
                    children: [
                      Image.network(
                        "https://manual-handling.ie/wp-content/uploads/2021/03/2.png",
                        fit: BoxFit.cover,
                      ),
                      Text("Hello"),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
