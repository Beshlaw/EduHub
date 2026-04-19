import 'package:edu_hub/presentation/login/login_screen.dart';
import 'package:edu_hub/presentation/login/widgets/accoun_question.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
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
            RoutesManger.toReplace(context, LoginScreen.routeName);
            context.signupNavigator.reset();
          },
          question: context.text.Alreadyhaveanaccount,
          answer: context.text.Login,
        ),
      ],
    );
  }
}
