import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/k_icon_background_color.dart';
import 'package:edu_hub/features/academic_results/model/academic_result_selector_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AcademicResultsContanierSelector extends StatelessWidget {
  const AcademicResultsContanierSelector({super.key, required this.item});
  final AcademicResultSelectorModel item;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: AppPadding.as8),
        padding: EdgeInsets.all(AppPadding.as32),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(AppRadius.as16),
          border: Border.all(color: kGrey, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KIconBackgroundColor(color: item.color, icon: item.icon),
            Gap(AppPadding.as20),
            Text(item.title, style: context.textTheme.bodyMedium),
            Text(
              item.subTitle,
              style: context.textTheme.displaySmall!.copyWith(
                color: kDescription,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
