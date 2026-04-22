import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/small_container_light_color.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class KTimer extends StatelessWidget {
  const KTimer({super.key});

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
