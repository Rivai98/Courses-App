import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileRepo {
  final supabaseClient = Supabase.instance.client;

  /// Get current user information
  Future<Either<String, Map<String, dynamic>>> getUserProfile() async {
    try {
      final user = supabaseClient.auth.currentUser;

      if (user == null) {
        return left('User not authenticated');
      }

      // Fetch user data from users table
      final response = await supabaseClient
          .from('users')
          .select()
          .eq('id', user.id)
          .single();

      return right(response);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }

  /// Logout user - sign out from Supabase
  Future<Either<String, void>> logout() async {
    try {
      await supabaseClient.auth.signOut();
      return right(null);
    } on Exception catch (e) {
      return left(e.toString());
    }
  }

  /// Get current user email
  String? getCurrentUserEmail() {
    return supabaseClient.auth.currentUser?.email;
  }

  /// Get current user name
  String? getCurrentUserName() {
    return supabaseClient.auth.currentUser?.userMetadata?['display_name'] ??
        'User';
  }
}
