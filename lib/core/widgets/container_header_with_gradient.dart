import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quizzes_body.dart';
import 'package:flutter/material.dart';

class ContainerHeaderWithGradient extends StatelessWidget {
  const ContainerHeaderWithGradient({
    super.key,
    required this.title,
    required this.subTitle,
  });
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Column(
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
                title,
                style: context.textTheme.titleLarge!.copyWith(
                  color: kTitleText,
                ),
              ),
              Text(
                subTitle,
                style: context.textTheme.displaySmall!.copyWith(
                  color: kDescription,
                ),
              ),
            ],
          ),
        ),
        QuizzesBody(),
      ],
    );
  }
}
