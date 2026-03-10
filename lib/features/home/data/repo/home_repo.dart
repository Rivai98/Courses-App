import 'package:dartz/dartz.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:e_learning_app/features/home/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRepo {
  late List<CourseModel> courses;
  Future<Either<String, List<CourseModel>>> getCourses() async {
    try {
      final res = await Supabase.instance.client.from("courses").select();
      courses = res.map((course) => CourseModel.fromJson(course)).toList();

      return right(courses);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, void>> getUserDetails() async {
    try {
      final user =  Supabase.instance.client.auth.currentUser;

    

      if (user == null) {
        return left('User data not found');
      }

      
      return right(null);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }
}
