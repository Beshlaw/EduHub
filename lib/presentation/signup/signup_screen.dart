import 'package:edu_hub/core/cubits/cubit/signup_navigator_counter_cubit.dart';
import 'package:edu_hub/presentation/login/widgets/auth_header.dart';
import 'package:edu_hub/presentation/login/widgets/language_floating_button.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/signup/widgets/signup_body_builder.dart';
import 'package:edu_hub/presentation/signup/widgets/signup_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
  static const String routeName = '/signup';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: LanguageFloatingButton(),
      body: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.as32),
              child: Column(
                children: [
                  AuthHeader(
                    headline: context.text.CreateNewAccount,
                    subHeadline:
                        context.text.Fillinthedetailsbelowtocreateyouraccount,
                  ),
                  Gap(AppHights.as24),
                  BlocBuilder<SignupNavigatorCounterCubit, int>(
                    builder: (context, state) {
                      return SignupIndicator(
                        steps: [
                          context.text.PersonalInformation,
                          context.text.GuardianInformation,
                          context.text.CreatePassword,
                        ],
                        currentPage: state,
                      );
                    },
                  ),
                ],
              ),
            ),
            Gap(AppHights.as24),
            SignupBodyBuilder(),
          ],
        ),
      ),
    );
  }
}
