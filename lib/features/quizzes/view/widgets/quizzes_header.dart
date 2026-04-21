import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/button_with_icon.dart';
import 'package:flutter/material.dart';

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
