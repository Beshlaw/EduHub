import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/auth/view/widgets/auth_container.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_footer.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_guardian_form.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_password_form.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_personal_form.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/cubit/sign_up_cubit.dart';
import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupBodyBuilder extends StatelessWidget {
  const SignupBodyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSubmit) {
          RoutesManager.to(context, HomeScreen.routeName);
        }
      },
      child: BlocBuilder<SignUpCubit, SignUpState>(
        builder: (context, state) {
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
                        context
                            .read<SignUpCubit>()
                            .personalInfoFormKey
                            .currentState!
                            .validate()) {
                      context.read<SignUpCubit>().goForward();
                    } else if (state is SignUpGuardian &&
                        context
                            .read<SignUpCubit>()
                            .guardianFormKey
                            .currentState!
                            .validate()) {
                      context.read<SignUpCubit>().goForward();
                    } else if (state is SignUpCredentials &&
                        context
                            .read<SignUpCubit>()
                            .credentialsFormKey
                            .currentState!
                            .validate()) {
                      context.read<SignUpCubit>().goForward();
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
        },
      ),
    );
  }
}
