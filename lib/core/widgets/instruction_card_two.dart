import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class InstructionCardTwo extends StatelessWidget {
  const InstructionCardTwo({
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
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as32,
        vertical: AppPadding.as12,
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(24),
        borderRadius: BorderRadius.circular(AppRadius.as14),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: AppHeights.as24),
          Gap(AppPadding.as6),
          Text(
            title,
            style: context.textTheme.displaySmall!.copyWith(
              color: kDescription,
            ),
          ),
          Gap(AppPadding.as6),

          Text(description, style: context.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
