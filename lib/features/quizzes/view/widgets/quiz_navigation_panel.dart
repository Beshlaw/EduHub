import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/all_container_big_shadow.dart';
import 'package:edu_hub/core/widgets/number_container.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuizNavigationPanel extends StatelessWidget {
  const QuizNavigationPanel({
    super.key,
    required this.currentPage,
    required this.totalQuestions,
  });

  final int currentPage;
  final int totalQuestions;

  @override
  Widget build(BuildContext context) {
    return AllContainerBigShadow(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.text.QuestionNavigation,
            style: context.textTheme.displayLarge,
          ),
          Gap(AppPadding.as12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              totalQuestions,
              (index) => NumberContainer(
                color: currentPage == index
                    ? kPrimaryColor
                    : currentPage > index
                    ? kDarkGreen
                    : kBlack,
                num: index + 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
