import 'package:edu_hub/features/forgot_password/view/widgets/forget_password_form.dart';
import 'package:edu_hub/features/forgot_password/view/widgets/login_back_button.dart';
import 'package:edu_hub/features/auth/view/widgets/accoun_question.dart';
import 'package:edu_hub/features/auth/view/widgets/auth_container.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/auth/view/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OTPForm extends StatelessWidget {
  const OTPForm({super.key, required this.onPressed});
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return AuthContainer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LoginBackButton(),
          Text(
            context.text.verifytheCode,
            style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
          ),
          TextContainerWithBorders(
            text: context.text.The4DigitCodesenttoyouremail,
          ),
          Form(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OTPFormItem(),
                OTPFormItem(),
                OTPFormItem(),
                OTPFormItem(),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onPressed,
            child: Text(
              context.text.Verify,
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
    );
  }
}

class OTPFormItem extends StatelessWidget {
  const OTPFormItem({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppWidths.as64,
      height: AppHeights.as68,
      child: TextFormField(
        onChanged: (value) => {
          if (value.length == 1) {FocusScope.of(context).nextFocus()},
        },
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: context.textTheme.titleLarge!.copyWith(color: kPrimaryColor),
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }
}
