import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/text_with_numbers.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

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
          TextWithNumbers(
            num: '1',
            text: context.text.Containsmultiplechoiceandessayquestions,
          ),
          Gap(AppPadding.as12),
          TextWithNumbers(num: '2', text: context.text.Timelimitis30minutes),
          Gap(AppPadding.as12),
          TextWithNumbers(
            num: '3',
            text: context.text.Essayanswersareautomaticallyevaluated,
          ),
          Gap(AppPadding.as12),
          TextWithNumbers(
            num: '4',
            text: context.text.Containsmultiplechoiceandessayquestions,
          ),
        ],
      ),
    );
  }
}
