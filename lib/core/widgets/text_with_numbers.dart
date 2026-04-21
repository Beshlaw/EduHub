import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class TextWithNumbers extends StatelessWidget {
  const TextWithNumbers({super.key, required this.num, required this.text});
  final String num;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(AppPadding.as6),
          decoration: BoxDecoration(
            color: kVeryLightBlue,
            shape: BoxShape.circle,
          ),
          child: Text(
            num,
            style: context.textTheme.displayMedium!.copyWith(
              color: kPrimaryColor,
            ),
          ),
        ),
        Gap(AppPadding.as8),
        Expanded(
          child: Text(
            text,
            style: context.textTheme.displayMedium!.copyWith(color: kBodyText),
          ),
        ),
      ],
    );
  }
}
