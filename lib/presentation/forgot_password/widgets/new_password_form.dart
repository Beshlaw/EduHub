import 'package:edu_hub/presentation/forgot_password/widgets/login_back_button.dart';
import 'package:edu_hub/presentation/login/widgets/accoun_question.dart';
import 'package:edu_hub/presentation/login/widgets/auth_container.dart';
import 'package:edu_hub/presentation/login/widgets/label_form_field.dart';
import 'package:edu_hub/presentation/login/widgets/password_text_form_field.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:edu_hub/presentation/signup/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class NewPasswordForm extends StatelessWidget {
  const NewPasswordForm({super.key, required this.onPressed});
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return AuthContainer(
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            LoginBackButton(),
            Text(
              context.text.ResetPassword,
              style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LabelFormField(
                  label: context.text.NewPassword,
                  formField: PasswordTextFormField(
                    hintText: context.text.Enterpassword,
                  ),
                ),
                Gap(AppHights.as16),
                LabelFormField(
                  label: context.text.ConfirmPassword,
                  formField: PasswordTextFormField(
                    hintText: context.text.Reenterpassword,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: onPressed,
              child: Text(
                context.text.Save,
                style: context.textTheme.bodyMedium!.copyWith(
                  color: kFrameBackground,
                ),
              ),
            ),
            AccountQuestion(
              onPressed: () {
                RoutesManger.to(context, SignupScreen.routeName);
              },
              question: context.text.Donthaveanaccount,
              answer: context.text.Signup,
            ),
          ],
        ),
      ),
    );
  }
}
