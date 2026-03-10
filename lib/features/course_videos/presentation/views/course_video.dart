import 'package:e_learning_app/core/constants/app_colors.dart';
import 'package:e_learning_app/core/theme/text_styles.dart';
import 'package:e_learning_app/features/course_videos/data/repo/course_videos_repo.dart';
import 'package:e_learning_app/features/course_videos/presentation/cubit/videos_cubit.dart';
import 'package:e_learning_app/features/course_videos/presentation/views/video_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseVideos extends StatelessWidget {
  final String courseId;
  const CourseVideos({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = VideosCubit(CourseVideosRepo());
        cubit.getVideoCourses(courseId);
        return cubit;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("Course Videos", style: TextStyles.pageTitle),
          backgroundColor: AppColors.primaryColor,
          centerTitle: true,
        ),
        body: BlocBuilder<VideosCubit, VideosState>(
          builder: (context, state) {
            if (state is VideosLoading) {
              return const Center(child: CircularProgressIndicator.adaptive());
            } else if (state is VideosError) {
              return Center(child: Text(state.message));
            } else if (state is VideosLoaded) {
              final coursesVideos = state.courseVideos;

              // return the appropriate widget based on the list
              return coursesVideos.isEmpty
                  ? const Center(child: Text("Nothing Video Uploaded Yet"))
                  : ListView.builder(
                      itemCount: coursesVideos.length,
                      itemBuilder: (context, index) {
                        final courseVideo = coursesVideos[index];
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(color: AppColors.primaryColor),
                                bottom: BorderSide(
                                  color: AppColors.primaryColor,
                                ),
                                left: BorderSide(color: AppColors.primaryColor),
                                right: BorderSide(
                                  color: AppColors.primaryColor,
                                ),
                              ),
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.secondaryColor,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 12.0,
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      courseVideo.title,
                                      style: TextStyles.bodyText.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      courseVideo.desc,
                                      style: TextStyles.labelTextStyle(context)
                                          .copyWith(
                                            fontWeight: FontWeight.w300,
                                            fontSize: 10.0,
                                          ),
                                    ),
                                  ],
                                ),
                                IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => VideoPlayerScreen(
                                          video: courseVideo,
                                        ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.play_arrow),
                                  color: AppColors.primaryColor,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
            } else {
              return const Center(child: Text("Nothing Found"));
            }
          },
        ),
      ),
    );
  }
}
