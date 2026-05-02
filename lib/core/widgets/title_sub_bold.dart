import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';

class TitleSubBold extends StatelessWidget {
  const TitleSubBold({
    super.key,
    required this.title,
    required this.subtitle,
    this.titleColor,
    this.subtitleColor,
  });

  final String title;
  final String subtitle;
  final Color? titleColor;
  final Color? subtitleColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.textTheme.labelSmall!.copyWith(
            color: titleColor ?? kDescription,
          ),
        ),
        Text(
          subtitle,
          style: context.textTheme.bodyMedium!.copyWith(
            color: subtitleColor ?? kTitleText,
          ),
        ),
      ],
    );
  }
}
