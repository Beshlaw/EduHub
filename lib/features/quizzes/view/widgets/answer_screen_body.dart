import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/core/widgets/all_container_big_shadow.dart';
import 'package:edu_hub/core/widgets/instruction_card_two.dart';
import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AnswerScreenBody extends StatelessWidget {
  const AnswerScreenBody({
    super.key,
    required this.score,
    required this.correctAnswers,
    required this.aiAssistance,
  });
  final double score;
  final int correctAnswers;
  final int aiAssistance;

  @override
  Widget build(BuildContext context) {
    return AllContainerBigShadow(
      child: Column(
        children: [
          Text(
            score.toString(),
            style: context.textTheme.headlineLarge!.copyWith(
              color: kPrimaryColor,
              fontSize: 48,
            ),
          ),
          Gap(AppPadding.as16),
          Text(
            '${context.text.OutOf} 100',
            style: context.textTheme.bodySmall!.copyWith(color: kDescription),
          ),
          Gap(AppPadding.as16),
          Container(
            padding: EdgeInsets.all(AppPadding.as12),
            decoration: BoxDecoration(
              color: kGreen.withAlpha(40),
              borderRadius: BorderRadius.circular(AppRadius.as12),
            ),
            child: Text(
              context.text.Excellent,
              style: context.textTheme.bodyMedium!.copyWith(color: kDarkGreen),
            ),
          ),
          Gap(AppPadding.as16),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: AppWidths.as128,
                height: AppHeights.as128,
                child: CircularProgressIndicator(
                  color: kDarkGreen,
                  value: score / 100,
                  strokeWidth: 12,
                  backgroundColor: kDescription.withAlpha(100),
                ),
              ),
              Column(
                children: [
                  Text(
                    score.toString(),
                    style: context.textTheme.headlineLarge,
                  ),
                  Text('Percentage', style: context.textTheme.displaySmall),
                ],
              ),
            ],
          ),
          Gap(AppPadding.as20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InstructionCardTwo(
                color: kDarkGreen,
                title: context.text.Score,
                description: score.toString(),
                icon: Icons.align_vertical_bottom_rounded,
              ),
              InstructionCardTwo(
                color: kPurple,
                title: context.text.AI,
                description: aiAssistance.toString(),
                icon: Icons.memory_rounded,
              ),
              InstructionCardTwo(
                color: kBlue,
                title: context.text.Correct,
                description: correctAnswers.toString(),
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
          ),
          Gap(AppPadding.as20),
          ElevatedButton(
            onPressed: () {
              RoutesManager.backReplace(context, HomeScreen.routeName);
            },
            child: Text(
              context.text.BacktoHome,
              style: context.textTheme.bodyMedium!.copyWith(color: kWhite),
            ),
          ),
        ],
      ),
    );
  }
}
