import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.authRepo) : super(AuthInitial());

  final AuthRepo authRepo;

  Future<void> signIn({required String password, required String email}) async {
    emit(LoginLaoding());
    final res = await authRepo.signIn(password: password, email: email);

    res.fold(
      (error) {
        emit(LoginError(errorMessage: error));
      },
      (sucess) {
        emit(LoginLoaded());
      },
    );
  }

  Future<void> signUp({required String email, required String password, required String name}) async {
    emit(SignUpLaoding());
    final res = await authRepo.signUp(name: name , password: password, email: email, );

    res.fold(
      (error) {
        emit(SignUpError(errorMessage: error));
      },
      (success) {
        emit(SignUpLoaded());
      },
    );
  }
}
