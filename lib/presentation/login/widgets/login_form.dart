import 'package:edu_hub/presentation/forgot_password/forget_password_screen.dart';
import 'package:edu_hub/presentation/home/home_screen.dart';
import 'package:edu_hub/presentation/login/widgets/accoun_question.dart';
import 'package:edu_hub/presentation/login/widgets/auth_container.dart';
import 'package:edu_hub/presentation/login/widgets/label_form_field.dart';
import 'package:edu_hub/presentation/login/widgets/password_text_form_field.dart';
import 'package:edu_hub/presentation/login/widgets/remember_me_box.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:edu_hub/presentation/signup/signup_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthContainer(
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.text.Login,
              style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
            ),
            Gap(AppPadding.as18),
            LabelFormField(
              label: context.text.Username,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: context.text.Enterusername,
                  prefixIcon: Icon(CupertinoIcons.person),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Password,
              formField: PasswordTextFormField(
                hintText: context.text.Enterpassword,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RememberMeBox(),
                TextButton(
                  style: TextButton.styleFrom(overlayColor: kPrimaryColor),
                  onPressed: () {
                    RoutesManger.to(context, ForgetPasswordScreen.routeName);
                  },
                  child: Text(
                    context.text.Forgotpasswordq,
                    style: context.textTheme.labelLarge!.copyWith(
                      color: kPrimaryColor,
                    ),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                RoutesManger.toReplace(context, HomeScreen.routeName);
              },
              child: Text(
                context.text.Login,
                style: context.textTheme.bodyMedium!.copyWith(
                  color: kFrameBackground,
                ),
              ),
            ),
            Gap(AppPadding.as24),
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
