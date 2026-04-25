import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/auth/view/widgets/auth_container.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_footer.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/signup_navigator_counter_cubit.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/signup_submit_cubit.dart';
import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupBodyBuilder extends StatelessWidget {
  const SignupBodyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupSubmitCubit, SignupSubmitState>(
      listener: (context, state) {
        if (state.navigateToHome) {
          context.read<SignupSubmitCubit>().consumeNavigation();
          context.signupNavigator.reset();
          RoutesManager.to(context, HomeScreen.routeName);
        }
      },
      child: BlocBuilder<SignupNavigatorCounterCubit, int>(
        builder: (context, state) {
          return AuthContainer(
            child: Column(
              children: [
                signupPages[state],
                SignupFooter(
                  onPressed: () {
                    if (state == signupPages.length - 1) {
                      // OLD UI LOGIC (commented as requested):
                      // RoutesManager.to(context, HomeScreen.routeName);
                      context.read<SignupSubmitCubit>().submit();
                    } else {
                      context.signupNavigator.nextPage();
                    }
                  },
                  child: state == signupPages.length - 1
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
