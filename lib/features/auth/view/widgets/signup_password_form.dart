import 'package:edu_hub/core/utils/app_utils.dart';
import 'package:edu_hub/core/widgets/label_form_field.dart';
import 'package:edu_hub/core/widgets/password_text_form_field.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupPasswordForm extends StatefulWidget {
  const SignupPasswordForm({super.key});

  @override
  State<SignupPasswordForm> createState() => _SignupPasswordFormState();
}

class _SignupPasswordFormState extends State<SignupPasswordForm> {
  final TextEditingController _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().credentialsFormKey,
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
            label: context.text.Password,
            formField: PasswordTextFormField(
              controller: _passwordController,
              onChanged: (value) {
                context.read<SignUpCubit>().password = value;
              },
              validator: (password) {
                if (password == null || password.isEmpty) {
                  return context.text.Passwordisrequired;
                } else if (!AppUtils.hasLowerCase(password)) {
                  return context.text.Passwordmustcontainalowercaseletter;
                } else if (!AppUtils.hasUpperCase(password)) {
                  return context.text.Passwordmustcontainanuppercaseletter;
                } else if (!AppUtils.hasMinLength(password)) {
                  return context.text.Passwordmustbeatleast8characters;
                } else if (!AppUtils.hasNumber(password)) {
                  return context.text.Passwordmustcontainanumber;
                }
                return null;
              },
              hintText: context.text.Enterpassword,
            ),
          ),
          LabelFormField(
            label: context.text.ConfirmPassword,
            formField: PasswordTextFormField(
              validator: (password) {
                if (password == null || password.isEmpty) {
                  return context.text.Confirmpasswordisrequired;
                } else if (password != _passwordController.text) {
                  return context.text.Passwordsdonotmatch;
                }
                return null;
              },
              hintText: context.text.Reenterpassword,
            ),
          ),
        ],
      ),
    );
  }
}
