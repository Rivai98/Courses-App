import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EnrollmentRepo {
  final sup = Supabase.instance.client;
  Future<Either<String, void>> enrollCourses(courseId, userId) async {
    try {
     
     
      final res = await sup.from('enrollments').insert({
        'user_id': userId,
        'course_id': courseId,
      });
      return right(null);
    } catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, bool>> checkEnroll({
    required String courseId,
    required String userId,
  }) async {
    try {
      final response = await sup
          .from("enrollments")
          .select()
          .eq("user_id", userId)
          .eq("course_id", courseId)
          .maybeSingle();
      return right(response != null);
    } on Exception catch (e) {}

    return left("User alreadry registred a course"); 
  }
}
