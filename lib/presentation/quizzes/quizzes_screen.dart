import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/presentation/profile/widgets/button_with_icon.dart';
import 'package:edu_hub/presentation/profile/widgets/warning_dailog.dart';
import 'package:edu_hub/presentation/quizzes/screen/quizzes_questions_screen.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/images_provider.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuizzesScreen extends StatelessWidget {
  const QuizzesScreen({super.key});
  static String routeName = '/quizzes';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: customAllAppBar(context, context.text.Quizzes),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.as24),
        child: ListView(
          children: [
            QuizzesHeader(),
            Gap(AppPadding.as24),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(AppPadding.as24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppRadius.as16),
                      topRight: Radius.circular(AppRadius.as16),
                    ),
                    gradient: kCardAI,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.text.WelcometotheSmartQuiz,
                        style: context.textTheme.titleLarge!.copyWith(
                          color: kTitleText,
                        ),
                      ),
                      Text(
                        context.text.Completethequizwithinthe,
                        style: context.textTheme.displaySmall!.copyWith(
                          color: kDescription,
                        ),
                      ),
                    ],
                  ),
                ),
                QuizzesBody(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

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
                builder: (context) => WarningDailog(
                  onPressed: () {
                    RoutesManger.toReplace(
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
                  size: AppHights.as16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InstructionCard extends StatelessWidget {
  const InstructionCard({
    super.key,
    required this.color,
    required this.title,
    required this.description,
    required this.icon,
  });
  final Color color;
  final IconData icon;
  final String title;
  final String description;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        color: color.withAlpha(24),
        borderRadius: BorderRadius.circular(AppRadius.as14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: AppHights.as32),
          Text(
            title,
            style: context.textTheme.displaySmall!.copyWith(
              color: kDescription,
            ),
          ),
          Text(
            description,
            style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
          ),
        ],
      ),
    );
  }
}

class QuizzesFooter extends StatelessWidget {
  const QuizzesFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as12),
        color: kFrameBackground,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.text.QuizInstructions,
            style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
          ),
          Gap(AppPadding.as12),
          ListNumbers(
            num: '1',
            text: context.text.Containsmultiplechoiceandessayquestions,
          ),
          Gap(AppPadding.as12),
          ListNumbers(num: '2', text: context.text.Timelimitis30minutes),
          Gap(AppPadding.as12),
          ListNumbers(
            num: '3',
            text: context.text.Essayanswersareautomaticallyevaluated,
          ),
          Gap(AppPadding.as12),
          ListNumbers(
            num: '4',
            text: context.text.Containsmultiplechoiceandessayquestions,
          ),
        ],
      ),
    );
  }
}

class ListNumbers extends StatelessWidget {
  const ListNumbers({super.key, required this.num, required this.text});
  final String num;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(AppPadding.as6),
          decoration: BoxDecoration(
            color: kVeryLightBlue,
            shape: BoxShape.circle,
          ),
          child: Text(
            num,
            style: context.textTheme.displayMedium!.copyWith(
              color: kPrimaryColor,
            ),
          ),
        ),
        Gap(AppPadding.as8),
        Expanded(
          child: Text(
            text,
            style: context.textTheme.displayMedium!.copyWith(color: kBodyText),
          ),
        ),
      ],
    );
  }
}

class QuizzesHeader extends StatelessWidget {
  const QuizzesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.text.ArtificialIntelligenceQuiz,
              style: context.textTheme.titleLarge!.copyWith(color: kBodyText),
            ),
            Text(
              context.text.ComputerScience,
              style: context.textTheme.displayMedium!.copyWith(
                color: kDescription,
              ),
            ),
          ],
        ),
        ButtonWithIcon(onTap: () {}, icon: Icons.memory),
      ],
    );
  }
}
