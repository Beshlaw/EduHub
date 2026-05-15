import 'package:edu_hub/core/utils/app_utils.dart';
import 'package:edu_hub/core/widgets/label_form_field.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/cubit/sign_up_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupPersonalForm extends StatefulWidget {
  const SignupPersonalForm({super.key});

  @override
  State<SignupPersonalForm> createState() => _SignupPersonalFormState();
}

class _SignupPersonalFormState extends State<SignupPersonalForm> {
  final nameController = TextEditingController();
  final nationalIDController = TextEditingController();
  final emailController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final countryController = TextEditingController();
  final governmentController = TextEditingController();
  final cityController = TextEditingController();
  final religionController = TextEditingController();

  @override
  void initState() {
    nameController.text = context.read<SignUpCubit>().name;
    nationalIDController.text = context.read<SignUpCubit>().nationalID;
    emailController.text = context.read<SignUpCubit>().email;
    phoneNumberController.text = context.read<SignUpCubit>().phoneNumber;
    countryController.text = context.read<SignUpCubit>().country;
    governmentController.text = context.read<SignUpCubit>().government;
    cityController.text = context.read<SignUpCubit>().city;
    religionController.text = context.read<SignUpCubit>().religion;
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    nationalIDController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    countryController.dispose();
    governmentController.dispose();
    cityController.dispose();
    religionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().personalInfoFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.text.CreateAccount,
            style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
          ),
          Gap(AppHeights.as24),
          LabelFormField(
            label: context.text.FullName,
            formField: TextFormField(
              controller: nameController,
              onChanged: (value) {
                context.read<SignUpCubit>().name = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.FullNameisrequired;
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: context.text.Enteryourfullname,
                prefixIcon: Icon(CupertinoIcons.person),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.NationalID,
            formField: TextFormField(
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              controller: nationalIDController,
              onChanged: (value) {
                context.read<SignUpCubit>().nationalID = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.NationalIDisrequired;
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: context.text.EnternationalID,
                prefixIcon: Icon(CupertinoIcons.person_2_square_stack),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Email,
            formField: TextFormField(
              controller: emailController,
              onChanged: (value) {
                context.read<SignUpCubit>().email = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.Emailisrequired;
                } else if (!AppUtils.isEmailValid(value)) {
                  return context.text.Pleaseenteravalidemail;
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: context.text.Enteryouremail,
                prefixIcon: Icon(CupertinoIcons.mail),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.PhoneNumber,
            formField: TextFormField(
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (value) {
                context.read<SignUpCubit>().phoneNumber = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.PhoneNumberisrequired;
                } else if (!AppUtils.isEgyptianPhoneValid(value)) {
                  return context.text.Pleaseenteravalidphonenumber;
                }
                return null;
              },
              controller: phoneNumberController,
              decoration: InputDecoration(
                hintText: context.text.Enteryourphonenumber,
                prefixIcon: Icon(CupertinoIcons.phone),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Country,
            formField: TextFormField(
              onChanged: (value) {
                context.read<SignUpCubit>().country = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.Countryisrequired;
                }
                return null;
              },
              controller: countryController,
              decoration: InputDecoration(
                hintText: context.text.Egypt,
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Government,
            formField: TextFormField(
              onChanged: (value) {
                context.read<SignUpCubit>().government = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.Governmentisrequired;
                }
                return null;
              },
              controller: governmentController,
              decoration: InputDecoration(
                hintText: context.text.Dakahlia,
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.City,
            formField: TextFormField(
              onChanged: (value) {
                context.read<SignUpCubit>().city = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.Cityisrequired;
                }
                return null;
              },
              controller: cityController,
              decoration: InputDecoration(
                hintText: context.text.Mansoura,
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Religion,
            formField: TextFormField(
              onChanged: (value) {
                context.read<SignUpCubit>().religion = value;
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.Religionisrequired;
                }
                return null;
              },
              controller: religionController,
              decoration: InputDecoration(
                hintText: context.text.Muslim,
                prefixIcon: Icon(CupertinoIcons.person),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
