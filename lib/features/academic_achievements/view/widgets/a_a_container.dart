import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/k_icon_box.dart';
import 'package:edu_hub/features/academic_achievements/model/academic_achievements_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AAContainer extends StatelessWidget {
  const AAContainer({super.key, required this.item});
  final AcademicAchievementsModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: AppPadding.as8),
      padding: EdgeInsets.all(AppPadding.as24),
      decoration: BoxDecoration(
        color: item.color.withAlpha(36),
        borderRadius: BorderRadius.circular(AppRadius.as14),
        border: Border.all(color: kGrey, width: 2),
      ),
      child: Row(
        children: [
          KIconBox(color: item.color, icon: item.icon),
          Gap(AppPadding.as16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: context.textTheme.displaySmall?.copyWith(
                  color: kDescription,
                ),
              ),
              Gap(AppPadding.as4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(item.value, style: context.textTheme.titleLarge),
                  Gap(AppPadding.as4),
                  item.measurementUnit != null
                      ? Text(
                          item.measurementUnit!,
                          style: context.textTheme.labelSmall!.copyWith(
                            color: kDescription,
                          ),
                        )
                      : SizedBox(),
                ],
              ),
              Gap(AppPadding.as4),
              Text(
                '${context.text.OutOf} 30 ${item.measurementUnit ?? ''}',
                style: context.textTheme.displaySmall?.copyWith(
                  color: kDescription,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
