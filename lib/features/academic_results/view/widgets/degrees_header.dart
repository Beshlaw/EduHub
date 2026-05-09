import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';

class DegreesHeader extends StatelessWidget {
  const DegreesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as32,
      ),
      decoration: BoxDecoration(
        color: kPrimaryColor.withAlpha(56),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.as16),
          topRight: Radius.circular(AppRadius.as16),
        ),
      ),
      child: Text(
        "Fourth Year - Information Systems - Faculty of Computers and Information 2024-2025",
        style: context.textTheme.bodyMedium!.copyWith(color: kTitleText),
      ),
    );
  }
}
