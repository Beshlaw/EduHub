import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AnswerScreenHeader extends StatelessWidget {
  const AnswerScreenHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppPadding.as16),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(AppPadding.as20),
            decoration: BoxDecoration(
              color: kGreen.withAlpha(40),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.star_outline_rounded,
              size: 40,
              color: kDarkGreen,
            ),
          ),
          Gap(AppPadding.as8),
          Text(
            context.text.QuizCompleted,
            style: context.textTheme.titleLarge!.copyWith(color: kTitleText),
          ),
          Gap(AppPadding.as4),
          Text(
            context.text.Youranswershavebeengradedsuccessfully,
            style: context.textTheme.displaySmall!.copyWith(
              color: kDescription,
            ),
          ),
        ],
      ),
    );
  }
}
