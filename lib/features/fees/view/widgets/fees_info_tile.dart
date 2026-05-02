import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/shadows.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/k_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FeesInfoTile extends StatelessWidget {
  const FeesInfoTile({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.amount,
    required this.description,
  });

  final Color color;
  final String title;
  final String amount;
  final String description;
  final IconData icon;

  Color _lightenColor(Color color, [double amount = 0.2]) {
    assert(amount >= 0 && amount <= 1);
    final HSLColor hsl = HSLColor.fromColor(color);
    final HSLColor lighter = hsl.withLightness(
      (hsl.lightness + amount).clamp(0.0, 1.0),
    );
    return lighter.toColor();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: AppPadding.as16),
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as16),
        color: _lightenColor(color, 0.35),
        boxShadow: kLightShadow,
      ),
      child: Row(
        children: [
          KIconButton(
            onTap: () {},
            color: color,
            icon: Icon(icon, size: AppHeights.as18, color: kWhite),
          ),
          Gap(AppPadding.as24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.textTheme.displaySmall!.copyWith(
                  color: kDescription,
                ),
              ),
              Gap(AppPadding.as4),
              Text(amount, style: context.textTheme.titleLarge),
              Gap(AppPadding.as4),
              Text(
                description,
                style: context.textTheme.bodyMedium!.copyWith(color: color),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
