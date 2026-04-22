import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/features/auth/view/widgets/accoun_question.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SignupFooter extends StatelessWidget {
  const SignupFooter({super.key, required this.onPressed, required this.child});
  final void Function() onPressed;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(AppPadding.as20),
        ElevatedButton(onPressed: onPressed, child: child),
        Gap(AppPadding.as24),
        AccountQuestion(
          onPressed: () {
            RoutesManager.toReplace(context, LoginScreen.routeName);
            context.signupNavigator.reset();
          },
          question: context.text.Alreadyhaveanaccount,
          answer: context.text.Login,
        ),
      ],
    );
  }
}
