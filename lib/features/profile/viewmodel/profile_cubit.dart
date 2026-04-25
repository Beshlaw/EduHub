import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileState {
  const ProfileState({required this.activePage, required this.navigateToLogin});

  final int activePage;
  final bool navigateToLogin;

  ProfileState copyWith({int? activePage, bool? navigateToLogin}) {
    return ProfileState(
      activePage: activePage ?? this.activePage,
      navigateToLogin: navigateToLogin ?? this.navigateToLogin,
    );
  }
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit()
    : super(const ProfileState(activePage: 0, navigateToLogin: false));

  void switchPage(int index) {
    emit(state.copyWith(activePage: index));
  }

  void confirmLogout() {
    emit(state.copyWith(navigateToLogin: true));
  }

  void consumeLogoutNavigation() {
    emit(state.copyWith(navigateToLogin: false));
  }
}
