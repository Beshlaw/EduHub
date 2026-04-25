import 'package:flutter_bloc/flutter_bloc.dart';

class LoginState {
  const LoginState({required this.navigateToHome, this.errorMessage});

  final bool navigateToHome;
  final String? errorMessage;

  LoginState copyWith({bool? navigateToHome, String? errorMessage}) {
    return LoginState(
      navigateToHome: navigateToHome ?? this.navigateToHome,
      errorMessage: errorMessage,
    );
  }
}

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState(navigateToHome: false));

  void submitLogin({required String username, required String password}) {
    if (username.trim().isEmpty || password.trim().isEmpty) {
      emit(
        state.copyWith(
          navigateToHome: false,
          errorMessage: 'Please fill username and password.',
        ),
      );
      return;
    }
    emit(state.copyWith(navigateToHome: true, errorMessage: null));
  }

  void consumeNavigation() {
    emit(state.copyWith(navigateToHome: false, errorMessage: null));
  }
}
