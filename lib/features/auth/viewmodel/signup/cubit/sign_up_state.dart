part of 'sign_up_cubit.dart';

sealed class SignUpState {}

final class SignUpLoading extends SignUpState {}

final class SignUpPersonal extends SignUpState {}

final class SignUpGuardian extends SignUpState {}

final class SignUpCredentials extends SignUpState {}

final class SignUpSuccess extends SignUpState {}

final class SignUpError extends SignUpState {
  final String message;

  SignUpError({required this.message});
}
