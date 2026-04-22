import 'package:edu_hub/features/onboarding/model/onboarding_page_model.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/features/auth/view/widgets/accoun_question.dart';
import 'package:edu_hub/core/widgets/small_indicator.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/features/auth/view/screens/signup_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OnboardingFooter extends StatelessWidget {
  const OnboardingFooter({
    super.key,
    required this.currentPage,
    required this.pageController,
    required this.onboardingPages,
  });
  final int currentPage;
  final PageController pageController;
  final List<OnboardingPageModel> onboardingPages;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
            (index) => Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.as4),
              child: KSmallIndicator(isSelected: currentPage == index),
            ),
          ),
        ),
        Gap(AppHeights.as48),
        ElevatedButton(
          onPressed: () {
            if (currentPage != onboardingPages.length - 1) {
              pageController.nextPage(
                duration: Duration(milliseconds: 600),
                curve: Curves.ease,
              );
            } else {
              RoutesManager.toReplace(context, LoginScreen.routeName);
            }
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentPage == 0
                    ? context.text.GetStarted
                    : currentPage == 1
                    ? context.text.Continue
                    : context.text.Login,
                style: context.textTheme.bodyMedium!.copyWith(color: kWhite),
              ),
              Gap(AppWidths.as6),
              Icon(
                kLocale == kEngLocale
                    ? CupertinoIcons.arrow_right
                    : CupertinoIcons.arrow_left,
                size: AppHeights.as24,
                color: kWhite,
              ),
            ],
          ),
        ),
        Gap(AppHeights.as8),
        Visibility(
          visible: currentPage == onboardingPages.length - 1,
          child: AccountQuestion(
            isCentered: true,
            onPressed: () {
              RoutesManager.to(context, SignupScreen.routeName);
            },
            question: context.text.Donthaveanaccount,
            answer: context.text.Signup,
          ),
        ),
      ],
    );
  }
}
