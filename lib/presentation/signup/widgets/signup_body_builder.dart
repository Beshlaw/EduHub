import 'package:edu_hub/core/cubits/cubit/signup_navigator_counter_cubit.dart';
import 'package:edu_hub/core/helpers.dart';
import 'package:edu_hub/presentation/home/home_screen.dart';
import 'package:edu_hub/presentation/login/widgets/auth_container.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:edu_hub/presentation/signup/widgets/signup_footer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class SignupBodyBuilder extends StatelessWidget {
  const SignupBodyBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignupNavigatorCounterCubit, int>(
      builder: (context, state) {
        return AuthContainer(
          child: Column(
            children: [
              signupPages[state],
              SignupFooter(
                onPressed: () {
                  if (state == signupPages.length - 1) {
                    RoutesManger.to(context, HomeScreen.routeName);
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
    );
  }
}
