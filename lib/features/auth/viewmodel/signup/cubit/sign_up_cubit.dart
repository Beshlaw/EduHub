import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpPersonal());
  final personalInfoFormKey = GlobalKey<FormState>();
  final guardianFormKey = GlobalKey<FormState>();
  final credentialsFormKey = GlobalKey<FormState>();
  String name = '';
  String nationalID = '';
  String email = '';
  String phoneNumber = '';
  String country = '';
  String government = '';
  String city = '';
  String religion = '';
  String gname = '';
  String gNationalID = '';
  String gPhoneNumber = '';
  String gJob = '';
  String gWorkPlace = '';
  String gPassword = '';
  void goForward() {
    if (state is SignUpPersonal) {
      emit(SignUpGuardian());
    } else if (state is SignUpGuardian) {
      emit(SignUpCredentials());
    } else if (state is SignUpCredentials) {
      emit(SignUpLoading());
      emit(
        SignUpSubmit(
          name: name,
          nationalID: nationalID,
          email: email,
          phoneNumber: phoneNumber,
          country: country,
          government: government,
          city: city,
          religion: religion,
          gname: gname,
          gNationalID: gNationalID,
          gPhoneNumber: gPhoneNumber,
          gJob: gJob,
          gWorkPlace: gWorkPlace,
          gPassword: gPassword,
        ),
      );
    }
  }

  void toggleChange(String page) {
    if (page == 'Personal Information' || page == 'المعلومات الشخصية') {
      emit(SignUpPersonal());
    } else if (page == 'Guardian Information' || page == "بيانات ولي الأمر") {
      if (state is SignUpPersonal) {
        return;
      } else {
        emit(SignUpGuardian());
      }
    }
  }
}
