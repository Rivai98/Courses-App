import 'package:e_learning_app/features/course_videos/data/models/course_video_model.dart';
import 'package:e_learning_app/features/course_videos/data/repo/course_videos_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'videos_state.dart';

class VideosCubit extends Cubit<VideosState> {
  VideosCubit(this.courseVideosRepo) : super(VideosInitial());
  CourseVideosRepo courseVideosRepo;

  Future<void> getVideoCourses(courseId) async {
    emit(VideosLoading());
    final res = await courseVideosRepo.getVideosCourse(courseId);
    res.fold(
      (error) {
        emit(VideosError(message: error));
      },
      (courseVideos) {
        emit(VideosLoaded(courseVideos: courseVideos));
      },
    );
  }
}
