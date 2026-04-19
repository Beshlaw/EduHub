import 'package:edu_hub/presentation/forgot_password/widgets/alert_dailog.dart';
import 'package:edu_hub/presentation/forgot_password/widgets/forget_password_form.dart';
import 'package:edu_hub/presentation/forgot_password/widgets/new_password_form.dart';
import 'package:edu_hub/presentation/forgot_password/widgets/otp_form.dart';
import 'package:edu_hub/presentation/login/widgets/auth_header.dart';
import 'package:edu_hub/presentation/login/widgets/language_floating_button.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});
  static const String routeName = '/forget_password';

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  PageController pageController = PageController();
  void nextPage() {
    pageController.nextPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: LanguageFloatingButton(),
      body: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.as32),
              child: AuthHeader(
                headline: context.text.ForgotPassword,
                subHeadline: context.text.Enteryourdetailstoresetyourpassword,
              ),
            ),
            AspectRatio(
              aspectRatio: 4 / 6,
              child: PageView(
                controller: pageController,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  ForgetPasswordForm(
                    onPressed: () {
                      nextPage();
                    },
                  ),
                  OTPForm(
                    onPressed: () {
                      nextPage();
                    },
                  ),
                  NewPasswordForm(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => KAlertDailog(),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
