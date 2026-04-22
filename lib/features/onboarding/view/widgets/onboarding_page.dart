import 'package:edu_hub/features/onboarding/model/onboarding_page_model.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.object});
  final OnboardingPageModel object;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(object.img, width: AppWidths.as310),
        Gap(AppHeights.as78),
        Text(
          object.title,
          style: context.textTheme.displayMedium!.copyWith(
            color: kPrimaryColor,
          ),
        ),
        Gap(AppHeights.as16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${object.sectionTitle1} ',
              style: context.textTheme.headlineLarge!.copyWith(
                color: kBodyText,
              ),
            ),
            Text(
              object.sectionTitle2,
              style: context.textTheme.headlineLarge!.copyWith(
                color: kPrimaryColor,
              ),
            ),
          ],
        ),
        Gap(AppHeights.as16),
        Text(
          object.subTitle,
          textAlign: TextAlign.center,
          style: context.textTheme.bodySmall!.copyWith(color: kDescription),
        ),
      ],
    );
  }
}
