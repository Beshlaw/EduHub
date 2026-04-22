import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/core/widgets/instruction_card.dart';
import 'package:edu_hub/core/widgets/warning_dialog.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_questions_screen.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quizzes_footer.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuizzesBody extends StatelessWidget {
  const QuizzesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.as24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(AppRadius.as16),
          bottomRight: Radius.circular(AppRadius.as16),
        ),
        color: kWhite,
      ),
      child: Column(
        children: [
          GridView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 167 / 124,
              crossAxisSpacing: AppPadding.as12,
              mainAxisSpacing: AppPadding.as12,
            ),
            children: [
              InstructionCard(
                color: kGreen,
                title: context.text.Duration,
                description: '30 minutes',
                icon: Icons.av_timer_sharp,
              ),
              InstructionCard(
                color: kBlue,
                title: context.text.TotalQuestions,
                description: '5',
                icon: Icons.description_rounded,
              ),
              InstructionCard(
                color: kOrange,
                title: context.text.AutoGrading,
                description: '2',
                icon: Icons.memory,
              ),
              InstructionCard(
                color: kPurple,
                title: context.text.TotalPoints,
                description: '100',
                icon: Icons.star_outline_rounded,
              ),
            ],
          ),
          Gap(AppPadding.as12),
          QuizzesFooter(),
          Gap(AppPadding.as12),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => WarningDialog(
                  onPressed: () {
                    RoutesManager.toReplace(
                      context,
                      QuizzesQuestionsScreen.routeName,
                    );
                  },
                  img: KImagesProvider.kAlert,
                  isBlue: true,
                  title: context.text.StartQuiz,
                  subTitle: context.text.Youcannotpausethequizonceitstarts,
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  context.text.StartQuiz,
                  style: context.textTheme.displayMedium!.copyWith(
                    color: kWhite,
                  ),
                ),
                Gap(AppPadding.as8),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: kWhite,
                  size: AppHeights.as16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
