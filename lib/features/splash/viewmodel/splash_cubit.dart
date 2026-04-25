import 'package:flutter_bloc/flutter_bloc.dart';

class SplashState {
  const SplashState({required this.navigateToOnboarding});

  final bool navigateToOnboarding;

  SplashState copyWith({bool? navigateToOnboarding}) {
    return SplashState(
      navigateToOnboarding: navigateToOnboarding ?? this.navigateToOnboarding,
    );
  }
}

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState(navigateToOnboarding: false));

  Future<void> start() async {
    await Future<void>.delayed(const Duration(seconds: 3));
    emit(state.copyWith(navigateToOnboarding: true));
  }

  void consumeNavigation() {
    emit(state.copyWith(navigateToOnboarding: false));
  }
}
