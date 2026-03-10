import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/course_videos/data/models/course_video_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseVideosRepo {
  final sup = Supabase.instance.client;

  /// Fetches all video records for a specific course.
  ///
  /// Returns a list of [CourseVideoModel] on success or an error message on
  /// failure.  The Supabase table is assumed to be named `videos` and to
  /// contain a `course_id` column linking each video to its course.
  Future<Either<String, List<CourseVideoModel>>> getVideosCourse(
    String courseId,
  ) async {
    try {
      final response = await sup
          .from('vidoes')
          .select()
          .eq('course_id', courseId);

      // Supabase returns a `List<dynamic>` when selecting rows.
      final data = (response as List<dynamic>);

      final courseVideos = data
          .map(
            (item) => CourseVideoModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();

      return right(courseVideos);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }
}
