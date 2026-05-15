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

class SignupGuardianForm extends StatefulWidget {
  const SignupGuardianForm({super.key});

  @override
  State<SignupGuardianForm> createState() => _SignupGuardianFormState();
}

class _SignupGuardianFormState extends State<SignupGuardianForm> {
  final nameController = TextEditingController();
  final nationalIDController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final jobController = TextEditingController();
  final workPlaceController = TextEditingController();
  @override
  void initState() {
    nameController.text = context.read<SignUpCubit>().gname;
    nationalIDController.text = context.read<SignUpCubit>().gNationalID;
    phoneNumberController.text = context.read<SignUpCubit>().gPhoneNumber;
    jobController.text = context.read<SignUpCubit>().gJob;
    workPlaceController.text = context.read<SignUpCubit>().gWorkPlace;
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    nationalIDController.dispose();
    phoneNumberController.dispose();
    jobController.dispose();
    workPlaceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().guardianFormKey,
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
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.FullNameisrequired;
                }
                return null;
              },
              onChanged: (value) {
                context.read<SignUpCubit>().gname = value;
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
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.NationalIDisrequired;
                }
                return null;
              },
              onChanged: (value) {
                context.read<SignUpCubit>().gNationalID = value;
              },
              decoration: InputDecoration(
                hintText: context.text.EnternationalID,
                prefixIcon: Icon(CupertinoIcons.person_2_square_stack),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.PhoneNumber,
            formField: TextFormField(
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              controller: phoneNumberController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.PhoneNumberisrequired;
                } else if (AppUtils.isEgyptianPhoneValid(value) == false) {
                  return context.text.Pleaseenteravalidphonenumber;
                }
                return null;
              },
              onChanged: (value) {
                context.read<SignUpCubit>().gPhoneNumber = value;
              },
              decoration: InputDecoration(
                hintText: context.text.Enteryourphonenumber,
                prefixIcon: Icon(CupertinoIcons.phone),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.Job,
            formField: TextFormField(
              controller: jobController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.Jobisrequired;
                }
                return null;
              },
              onChanged: (value) {
                context.read<SignUpCubit>().gJob = value;
              },
              decoration: InputDecoration(
                hintText: context.text.Enterguardianjob,
                prefixIcon: Icon(Icons.work_outline_rounded),
              ),
            ),
          ),
          LabelFormField(
            label: context.text.WorkPlace,
            formField: TextFormField(
              controller: workPlaceController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.text.WorkPlaceisrequired;
                }
                return null;
              },
              onChanged: (value) {
                context.read<SignUpCubit>().gWorkPlace = value;
              },
              decoration: InputDecoration(
                hintText: context.text.Mansoura,
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
