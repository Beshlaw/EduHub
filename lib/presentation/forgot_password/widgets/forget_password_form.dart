import 'package:edu_hub/presentation/forgot_password/widgets/login_back_button.dart';
import 'package:edu_hub/presentation/login/widgets/accoun_question.dart';
import 'package:edu_hub/presentation/login/widgets/auth_container.dart';
import 'package:edu_hub/presentation/login/widgets/label_form_field.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:edu_hub/presentation/signup/signup_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPasswordForm extends StatelessWidget {
  const ForgetPasswordForm({super.key, required this.onPressed});
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return AuthContainer(
      child: Form(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LoginBackButton(),
            Text(
              context.text.ResetPassword,
              style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
            ),
            LabelFormField(
              label: context.text.NationalID,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: context.text.EnternationalID,
                  prefixIcon: Icon(CupertinoIcons.person_2_square_stack),
                ),
              ),
            ),
            LabelFormField(
              label: context.text.Email,
              formField: TextFormField(
                decoration: InputDecoration(
                  hintText: context.text.Enteryouremail,
                  prefixIcon: Icon(CupertinoIcons.mail),
                ),
              ),
            ),
            TextContainerWithBorders(
              text: context.text.Apasswordresetlinkwillbesenttoyouremail,
            ),
            ElevatedButton(
              onPressed: onPressed,
              child: Text(
                context.text.SendCode,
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

class TextContainerWithBorders extends StatelessWidget {
  const TextContainerWithBorders({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: AppPadding.as12,
        horizontal: AppPadding.as24,
      ),
      decoration: BoxDecoration(
        color: kPrimaryColor.withAlpha(24),
        border: Border.all(color: kPrimaryColor, width: 1.75.w),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Text(
        textAlign: TextAlign.center,
        text,
        style: context.textTheme.labelSmall!.copyWith(color: kPrimaryColor),
      ),
    );
  }
}
