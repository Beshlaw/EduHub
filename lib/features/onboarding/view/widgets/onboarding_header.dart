import 'package:edu_hub/features/onboarding/model/onboarding_page_model.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Visibility(
          visible: currentPage != 0,
          child: InkWell(
            onTap: () {
              pageController.previousPage(
                duration: Duration(milliseconds: 600),
                curve: Curves.ease,
              );
            },
            child: Icon(
              kLocale == kEngLocale
                  ? CupertinoIcons.arrow_left
                  : CupertinoIcons.arrow_right,
            ),
          ),
        ),
        Visibility(
          visible: currentPage != 2,
          child: InkWell(
            onTap: () {
              pageController.animateToPage(
                onboardingPages.length - 1,
                duration: Duration(milliseconds: 600),
                curve: Curves.ease,
              );
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidths.as20,
                vertical: AppHeights.as10,
              ),
              decoration: BoxDecoration(
                color: kGrey,
                borderRadius: BorderRadius.circular(AppRadius.as14),
              ),
              child: Text(
                context.text.Skip,
                style: context.textTheme.bodySmall!.copyWith(
                  color: kDescription,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
