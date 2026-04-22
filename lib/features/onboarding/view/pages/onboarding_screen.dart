import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/features/onboarding/view/widgets/onboarding_footer.dart';
import 'package:edu_hub/features/onboarding/view/widgets/onboarding_header.dart';
import 'package:edu_hub/features/onboarding/view/widgets/onboarding_page.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  static const String routeName = '/onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppPadding.as16),
          child: ListView(
            children: [
              OnboardingHeader(
                currentPage: currentPage,
                pageController: pageController,
                onboardingPages: getOnboardingPages(context),
              ),
              Gap(AppHeights.as32),
              SizedBox(
                height: AppHeights.as500,
                child: PageView(
                  physics: NeverScrollableScrollPhysics(),
                  onPageChanged: (value) {
                    setState(() {
                      currentPage = value;
                    });
                  },
                  controller: pageController,
                  children: List.generate(
                    getOnboardingPages(context).length,
                    (index) => OnboardingPage(
                      object: getOnboardingPages(context)[index],
                    ),
                  ),
                ),
              ),
              Gap(AppHeights.as16),
              OnboardingFooter(
                currentPage: currentPage,
                pageController: pageController,
                onboardingPages: getOnboardingPages(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
