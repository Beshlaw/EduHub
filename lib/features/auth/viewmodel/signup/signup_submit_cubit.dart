import 'package:flutter_bloc/flutter_bloc.dart';

class SignupSubmitState {
  const SignupSubmitState({required this.navigateToHome});

  final bool navigateToHome;

  SignupSubmitState copyWith({bool? navigateToHome}) {
    return SignupSubmitState(
      navigateToHome: navigateToHome ?? this.navigateToHome,
    );
  }
}

class SignupSubmitCubit extends Cubit<SignupSubmitState> {
  SignupSubmitCubit() : super(const SignupSubmitState(navigateToHome: false));

  void submit() {
    emit(state.copyWith(navigateToHome: true));
  }

  void consumeNavigation() {
    emit(state.copyWith(navigateToHome: false));
  }
}
