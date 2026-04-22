import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/all_container_big_shadow.dart';
import 'package:edu_hub/features/quizzes/view/widgets/timer.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuizzesQuestionsHeader extends StatelessWidget {
  const QuizzesQuestionsHeader({
    super.key,
    required this.indexLength,
    required this.currentIndex,
  });
  final int indexLength;
  final int currentIndex;
  @override
  Widget build(BuildContext context) {
    return AllContainerBigShadow(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.text.ArtificialIntelligenceQuiz,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleLarge!.copyWith(
                        color: kTitleText,
                      ),
                    ),
                    Text(
                      context.text.ComputerScience,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.displaySmall!.copyWith(
                        color: kDescription,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(AppPadding.as4),
              KTimer(),
            ],
          ),
          Gap(AppPadding.as12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.text.Progress,
                style: context.textTheme.labelSmall!.copyWith(color: kBodyText),
              ),
              Text(
                '${currentIndex + 1} / $indexLength',
                style: context.textTheme.labelLarge!.copyWith(color: kBodyText),
              ),
            ],
          ),
          Gap(AppPadding.as12),
          LinearProgressIndicator(
            value: (currentIndex + 1) / indexLength,
            backgroundColor: kLightGray,
            color: kPrimaryColor,
            minHeight: AppHeights.as8,
            borderRadius: BorderRadius.circular(999),
          ),
        ],
      ),
    );
  }
}
