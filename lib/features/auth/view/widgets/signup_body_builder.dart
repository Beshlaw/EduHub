import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/features/auth/view/widgets/auth_container.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_footer.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_guardian_form.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_password_form.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_personal_form.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/cubit/sign_up_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupBodyBuilder extends StatelessWidget {
  const SignupBodyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          RoutesManager.toReplace(context, LoginScreen.routeName);
        }
      },
      child: BlocBuilder<SignUpCubit, SignUpState>(
        builder: (context, state) {
          if (state is SignUpLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SignUpError) {
            return Center(
              child: Text(
                state.message,
                style: context.textTheme.bodyMedium!.copyWith(color: kError),
              ),
            );
          } else {
            return AuthContainer(
              child: Column(
                children: [
                  if (state is SignUpPersonal)
                    SignupPersonalForm()
                  else if (state is SignUpGuardian)
                    SignupGuardianForm()
                  else if (state is SignUpCredentials)
                    SignupPasswordForm(),
                  SignupFooter(
                    onPressed: () {
                      if (state is SignUpPersonal &&
                          context.signUpCubit.personalInfoFormKey.currentState!
                              .validate()) {
                        context.signUpCubit.goForward();
                      } else if (state is SignUpGuardian &&
                          context.signUpCubit.guardianFormKey.currentState!
                              .validate()) {
                        context.signUpCubit.goForward();
                      } else if (state is SignUpCredentials &&
                          context.signUpCubit.credentialsFormKey.currentState!
                              .validate()) {
                        context.signUpCubit.goForward();
                      }
                    },
                    child: state is SignUpCredentials
                        ? Text(
                            context.text.CreateAccount,
                            style: context.textTheme.bodyMedium!.copyWith(
                              color: kFrameBackground,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                context.text.NextStep,
                                style: context.textTheme.bodyMedium!.copyWith(
                                  color: kFrameBackground,
                                ),
                              ),
                              Gap(AppWidths.as8),
                              Icon(
                                kLocale == kEngLocale
                                    ? CupertinoIcons.arrow_right
                                    : CupertinoIcons.arrow_left,
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
