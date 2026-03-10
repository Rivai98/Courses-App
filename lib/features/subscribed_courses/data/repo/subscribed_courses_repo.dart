import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SubscribedCoursesRepo {
  late List<CourseModel> subscribedCourses;

  Future<Either<String, List<CourseModel>>> getSubscribedCourses(userId) async {
    try {
      final res = await Supabase.instance.client
          .from("enrollments")
          .select('''
            id, 
            courses(id,title,desc,image )

          ''')
          .eq("user_id", userId);

      final subscribedCourses = res
          .map((item) => CourseModel.fromJson(item['courses']))
          .toList();

      return right(subscribedCourses);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }
}
