import 'package:e_learning_app/features/profile/data/repo/profile_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this.profileRepo) : super(ProfileInitial());

  final ProfileRepo profileRepo;

  /// Fetch user profile information
  Future<void> loadUserProfile() async {
    emit(ProfileLoading());

    try {
      final userName = profileRepo.getCurrentUserName() ?? 'User';
      final userEmail = profileRepo.getCurrentUserEmail() ?? 'No Email';

      // In future, fetch isPremium from database
      const isPremium = true;

      emit(
        ProfileLoaded(
          userName: userName,
          userEmail: userEmail,
          isPremium: isPremium,
        ),
      );
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }

  /// Logout user
  Future<void> logout() async {
    emit(LogoutLoading());

    final result = await profileRepo.logout();

    result.fold(
      (error) {
        emit(LogoutError(message: error));
      },
      (_) {
        emit(LogoutSuccess());
      },
    );
  }
}
