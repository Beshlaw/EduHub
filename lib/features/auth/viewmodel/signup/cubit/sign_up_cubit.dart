import 'package:edu_hub/core/models/user_register_data_model.dart';
import 'package:edu_hub/core/services/network_services.dart';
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
  String password = '';
  void goForward() async {
    if (state is SignUpPersonal) {
      emit(SignUpGuardian());
    } else if (state is SignUpGuardian) {
      emit(SignUpCredentials());
    } else if (state is SignUpCredentials) {
      emit(SignUpLoading());
      try {
        List<String> nameParts = name.trim().split(' ');
        String firstName = nameParts[0];
        String lastName = nameParts.length > 1
            ? nameParts.sublist(1).join(" ")
            : 'LastName';

        List<String> gnameParts = gname.trim().split(' ');
        String gfirstName = gnameParts[0];
        String glastName = gnameParts.length > 1
            ? gnameParts.sublist(1).join(" ")
            : 'LastName';
        await NetworkServices().registerUser(
          UserRegisterDataModel(
            userName: firstName + phoneNumber,
            firstName: firstName,
            lastName: lastName,
            nationalId: int.parse(nationalID),
            emailAddress: email,
            phone: int.parse(phoneNumber),
            government: government,
            city: city,
            address: country,
            gender: religion,
            parentFirstName: gfirstName,
            parentLastName: glastName,
            parentNationalId: int.parse(gNationalID),
            parentPhoneNumber: gPhoneNumber,
            parentCity: city,
            parentGovernment: government,
            parentJob: gJob,
            parentJobLocation: gWorkPlace,
            password: password,
            arabicFirstName: 'الاسم الأول',
            arabicLastName: 'اسم العائلة',
            dateOfBirth: '2000-01-01',
            grade: 1,
            department: 'is',
            faculty: 'cs',
            section: 1,
            year: '2023',
          ),
        );
        emit(SignUpSuccess());
      } catch (e) {
        emit(SignUpError(message: e.toString()));
      }
      // emit(
      //   SignUpSubmit(
      //     name: name,
      //     nationalID: nationalID,
      //     email: email,
      //     phoneNumber: phoneNumber,
      //     country: country,
      //     government: government,
      //     city: city,
      //     religion: religion,
      //     gname: gname,
      //     gNationalID: gNationalID,
      //     gPhoneNumber: gPhoneNumber,
      //     gJob: gJob,
      //     gWorkPlace: gWorkPlace,
      //     gPassword: password,
      //   ),
      // );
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
