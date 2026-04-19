import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/shadows.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuizzesQuestionsScreen extends StatefulWidget {
  const QuizzesQuestionsScreen({super.key});
  static String routeName = '/quizzes_questions';

  @override
  State<QuizzesQuestionsScreen> createState() => _QuizzesQuestionsScreenState();
}

class _QuizzesQuestionsScreenState extends State<QuizzesQuestionsScreen> {
  List<String> options = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];
  String? selectedOption = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: customAllAppBar(context, context.text.Quizzes),
      body: ListView(
        children: [
          QuizzesQuestionsHeader(),
          AllContianerBigShadow(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: kPrimaryColor,
                        borderRadius: BorderRadius.circular(AppRadius.as14),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: AppPadding.as16,
                        vertical: AppPadding.as8,
                      ),
                      child: Text(
                        '1',
                        style: context.textTheme.bodyLarge!.copyWith(
                          color: kWhite,
                        ),
                      ),
                    ),
                    Gap(AppPadding.as12),
                    SmallContainerLightColor(
                      color: kPrimaryColor,
                      child: Text(
                        context.text.MultipleChoice,
                        style: context.textTheme.displayMedium!.copyWith(
                          color: kTitleText,
                        ),
                      ),
                    ),
                    Gap(AppPadding.as12),
                    SmallContainerLightColor(
                      color: kPurple,
                      child: Text(
                        '20 ${context.text.points}',
                        style: context.textTheme.displayMedium!.copyWith(
                          color: kPurple,
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(AppPadding.as16),
                Text(
                  'What is the definition of Artificial Intelligence?',
                  style: context.textTheme.bodyMedium,
                ),
                RadioGroup(
                  groupValue: selectedOption,
                  onChanged: (value) {
                    setState(() {
                      selectedOption = value.toString();
                    });
                  },
                  child: Column(
                    children: List.generate(
                      options.length,
                      (index) => CustomRadioListTile(value: options[index]),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomRadioListTile extends StatelessWidget {
  const CustomRadioListTile({super.key, required this.value});
  final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppPadding.as16),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as12,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as14),
        border: Border.all(color: kGrey, width: 1.24),
      ),
      child: RadioListTile<String>(
        tileColor: kLightBlue,
        activeColor: kPrimaryColor,
        value: value,
        title: Text(value, style: context.textTheme.bodyMedium),
      ),
    );
  }
}

class SmallContainerLightColor extends StatelessWidget {
  const SmallContainerLightColor({
    super.key,
    required this.color,
    required this.child,
  });
  final Color color;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color.withAlpha(50),
        borderRadius: BorderRadius.circular(AppRadius.as14),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as8,
        vertical: AppPadding.as4,
      ),
      child: child,
    );
  }
}

class QuizzesQuestionsHeader extends StatelessWidget {
  const QuizzesQuestionsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return AllContianerBigShadow(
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
              Timer(),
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
                '1/5',
                style: context.textTheme.labelLarge!.copyWith(color: kBodyText),
              ),
            ],
          ),
          Gap(AppPadding.as12),
          LinearProgressIndicator(
            value: 1 / 5,
            backgroundColor: kLightGray,
            color: kPrimaryColor,
            minHeight: AppHights.as8,
            borderRadius: BorderRadius.circular(999),
          ),
        ],
      ),
    );
  }
}

class Timer extends StatelessWidget {
  const Timer({super.key});

  @override
  Widget build(BuildContext context) {
    return SmallContainerLightColor(
      color: kPrimaryColor,
      child: Row(
        children: [
          Text(
            '29:51',
            style: context.textTheme.displayLarge!.copyWith(color: kTitleText),
          ),
          Gap(AppPadding.as2),
          Icon(
            Icons.access_time_rounded,
            color: kTitleText,
            size: AppWidths.as16,
          ),
        ],
      ),
    );
  }
}

class AllContianerBigShadow extends StatelessWidget {
  const AllContianerBigShadow({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppPadding.as16),
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(AppRadius.as16),
        boxShadow: kBigShadow,
      ),
      child: child,
    );
  }
}
