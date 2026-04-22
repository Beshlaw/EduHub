import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.headline,
    required this.subHeadline,
  });
  final String headline;
  final String subHeadline;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(KImagesProvider.kBlackLogo, height: AppHeights.as88),
        Text(
          headline,
          style: context.textTheme.headlineLarge!.copyWith(color: kBodyText),
        ),
        Gap(AppPadding.as8),
        Text(
          subHeadline,
          textAlign: TextAlign.center,
          style: context.textTheme.bodySmall!.copyWith(color: kDescription),
        ),
      ],
    );
  }
}
