import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';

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
          Icon(icon, color: color, size: AppHeights.as32),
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
