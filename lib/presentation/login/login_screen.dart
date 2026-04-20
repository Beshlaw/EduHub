import 'package:edu_hub/presentation/login/widgets/auth_header.dart';
import 'package:edu_hub/presentation/login/widgets/language_floating_button.dart';
import 'package:edu_hub/presentation/login/widgets/login_form.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const String routeName = '/login';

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
                headline: context.text.StudentServicesPortal,
                subHeadline: context.text.MansouraUniversity,
              ),
            ),
            Gap(AppPadding.as24),
            LoginForm(),
          ],
        ),
      ),
    );
  }
}
