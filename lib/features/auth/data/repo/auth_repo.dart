import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepo {
  SupabaseClient supabseClient = Supabase.instance.client;

  Future<Either<String, void>> signIn({
    required String password,
    required String email,
  }) async {
    try {
      final response = await supabseClient.auth.signInWithPassword(
        password: password,
        email: email,
      );
      return right(null);
    } on AuthException catch (e) {
      return left(e.toString());
    } on Exception catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, void>> signUp({
    required String password,
    required String email,
    required String name,
  }) async {
    try {
      final response = await supabseClient.auth.signUp(
        password: password,
        email: email,
        data: {"display_name": name},
      );
      await saveUserData(name: name, email: email);
      return right(null);
    } on AuthException catch (e) {
      return left(e.toString());
    } on Exception catch (e) {
      return left(e.toString());
    }
  }

  Future<Either<String, void>> saveUserData({
    required String name,
    required String email,
  }) async {
    try {
      final res = await supabseClient.from("users").insert({
        "id": supabseClient.auth.currentUser!.id,
        "name": name,
        "email": email,
      });
      return right(null);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }
}
