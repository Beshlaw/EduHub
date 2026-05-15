part of 'sign_up_cubit.dart';

sealed class SignUpState {}

final class SignUpLoading extends SignUpState {}

final class SignUpPersonal extends SignUpState {}

final class SignUpGuardian extends SignUpState {}

final class SignUpCredentials extends SignUpState {}

final class SignUpSubmit extends SignUpState {
  final String name;
  final String nationalID;
  final String email;
  final String phoneNumber;
  final String country;
  final String government;
  final String city;
  final String religion;
  final String gname;
  final String gNationalID;
  final String gPhoneNumber;
  final String gJob;
  final String gWorkPlace;
  final String gPassword;

  SignUpSubmit({
    required this.name,
    required this.nationalID,
    required this.email,
    required this.phoneNumber,
    required this.country,
    required this.government,
    required this.city,
    required this.religion,
    required this.gname,
    required this.gNationalID,
    required this.gPhoneNumber,
    required this.gJob,
    required this.gWorkPlace,
    required this.gPassword,
  });
}
