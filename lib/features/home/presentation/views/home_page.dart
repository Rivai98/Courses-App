import 'package:e_learning_app/core/routing/app_routes.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:e_learning_app/core/widgets/custom_button.dart';
import 'package:e_learning_app/features/course_details/presentation/views/course_details.dart';
import 'package:e_learning_app/features/home/presentation/views/home_cubit/home_cubit.dart';
import 'package:e_learning_app/features/home/presentation/views/widgets/header_home_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderHomeWidget(),
              BlocBuilder<HomeCubit, HomeState>(
                bloc: BlocProvider.of<HomeCubit>(context),
                builder: (context, state) {
                  if (state is HomeLoading) {
                    return Center(child: CircularProgressIndicator.adaptive());
                  } else if (state is HomeError) {
                    return Center(child: Text(state.message));
                  } else if (state is HomeLoaded) {
                    final courses = state.courses;

                    if (courses.isEmpty) {
                      return Center(child: Text("Not Found Courses "));
                    }

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: courses.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.65,
                            ),

                        itemBuilder: (context, index) {
                          final courseItem = courses[index];
                          return Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.network(
                                    courseItem.image,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  courseItem.title,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),

                                Text(
                                  "${courseItem.price} EGP",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyles.labelTextStyle(
                                    context,
                                  ).copyWith(color: Colors.grey),
                                ),
                                const SizedBox(height: 5),
                                SizedBox(
                                  height:
                                      MediaQuery.sizeOf(context).height * .07,
                                  width: MediaQuery.sizeOf(context).width * .4,
                                  child: CustomButton(
                                    text: "Show Details",
                                    onPressed: () {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.courseDetails,
                                        arguments: courseItem,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return SizedBox(child: Text("Item not found"));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
