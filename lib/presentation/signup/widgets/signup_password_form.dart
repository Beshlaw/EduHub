import 'package:edu_hub/presentation/login/widgets/label_form_field.dart';
import 'package:edu_hub/presentation/login/widgets/password_text_form_field.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SignupPasswordForm extends StatelessWidget {
  const SignupPasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.text.CreateAccount,
            style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
          ),
          Gap(AppHights.as24),
          LabelFormField(
            label: context.text.Password,
            formField: PasswordTextFormField(
              hintText: context.text.Enterpassword,
            ),
          ),
          LabelFormField(
            label: context.text.ConfirmPassword,
            formField: PasswordTextFormField(
              hintText: context.text.Reenterpassword,
            ),
          ),
        ],
      ),
    );
  }
}
