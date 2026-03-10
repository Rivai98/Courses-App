import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/functions.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:e_learning_app/core/widgets/custom_button.dart';
import 'package:e_learning_app/features/course_details/data/repo/enrollment_repo.dart';
import 'package:e_learning_app/features/course_details/presentation/cubit/enrollment_cubit.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseDetails extends StatelessWidget {
  final CourseModel course;

  const CourseDetails({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EnrollmentCubit, EnrollmentState>(
      listener: (context, state) {
        if (state is EnrollmentErrorState) {
          snackBar(context, state.message);
        } else if (state is EnrollmentSuccessState) {
          snackBar(context, "Enrolled successfully!");
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.primaryColor,
            title: Text(
              "Course Details",
              style: TextStyles.pageTitle.copyWith(
                color: AppColors.secondaryColor,
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Course Image
                Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.grey[200],
                  child: Image.network(
                    course.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: Colors.grey[400],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),

                // Course Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(course.title, style: TextStyles.pageTitle),
                ),
                const SizedBox(height: 12),

                // Price
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "${course.price} EGP",
                    style: TextStyles.priceText,
                  ),
                ),
                const SizedBox(height: 24),

                // Description Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Description", style: TextStyles.sectionHeading),
                      const SizedBox(height: 12),
                      Text(course.desc, style: TextStyles.bodyText),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Start Course Button
                state is EnrollmentLoading
                    ? CircularProgressIndicator()
                    : state is EnrollmentInitial
                    ? SizedBox()
                    /* ? Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                        ).copyWith(bottom: 24),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: CustomButton(
                            text: "Enrolled",

                            onPressed: null,
                          ),
                        ),
                      ) */
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                        ).copyWith(bottom: 24),
                        child: SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: CustomButton(
                            text:
                                state is AlreadyEnrolledState ||
                                    state is EnrollmentSuccessState
                                ? "Enrolled"
                                : "Enroll Course",
                            onPressed: () {
                              if (state is NotEnrolledState ||
                                  state is EnrollmentErrorState ||
                                  state is EnrollmentInitial) {
                                context.read<EnrollmentCubit>().enrollCourses(
                                  course.id,
                                  Supabase.instance.client.auth.currentUser!.id,
                                );
                              }
                            },
                          ),
                        ),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
