import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuizNavigationButtons extends StatelessWidget {
  const QuizNavigationButtons({
    super.key,
    required this.currentPage,
    required this.totalQuestions,
    required this.isTimerFinished,
    required this.onPrevious,
    required this.onNext,
    required this.onTimerFinished,
  });

  final int currentPage;
  final int totalQuestions;
  final bool isTimerFinished;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onTimerFinished;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.as16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kTitleBackground,
              ),
              onPressed: isTimerFinished ? onTimerFinished : onPrevious,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.arrow_back_ios_rounded,
                    color: kBlack.withAlpha(200),
                    size: AppWidths.as16,
                  ),
                  Text(
                    context.text.Previous,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kBlack.withAlpha(200),
                    ),
                  ),
                  const SizedBox(),
                ],
              ),
            ),
          ),
          Gap(AppPadding.as8),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: currentPage == totalQuestions - 1
                    ? kDarkGreen
                    : kPrimaryColor,
              ),
              onPressed: isTimerFinished ? onTimerFinished : onNext,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(),
                  Text(
                    currentPage == totalQuestions - 1
                        ? context.text.SubmitQuiz
                        : context.text.Next,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: kWhite,
                    ),
                  ),
                  Icon(
                    currentPage == totalQuestions - 1
                        ? CupertinoIcons.paperplane
                        : Icons.arrow_forward_ios_rounded,
                    color: kWhite,
                    size: AppWidths.as16,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
