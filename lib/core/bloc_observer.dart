import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    print('🟡 onChange -- ${bloc.runtimeType}');
    print('   currentState: ${change.currentState}');
    print('   nextState: ${change.nextState}');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    print('🔴 onError -- ${bloc.runtimeType}');
    print('   error: $error');
    super.onError(bloc, error, stackTrace);
  }
}
