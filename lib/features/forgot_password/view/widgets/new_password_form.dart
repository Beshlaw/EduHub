import 'package:edu_hub/features/forgot_password/view/widgets/login_back_button.dart';
import 'package:edu_hub/features/auth/view/widgets/accoun_question.dart';
import 'package:edu_hub/features/auth/view/widgets/auth_container.dart';
import 'package:edu_hub/core/widgets/label_form_field.dart';
import 'package:edu_hub/core/widgets/password_text_form_field.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/auth/view/screens/signup_screen.dart';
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
                Gap(AppHeights.as16),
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
                RoutesManager.to(context, SignupScreen.routeName);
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
