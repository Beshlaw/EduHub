import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';

class NumberContainer extends StatelessWidget {
  const NumberContainer({super.key, required this.color, required this.num});
  final Color color;
  final int num;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppRadius.as14),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as24,
        vertical: AppPadding.as8,
      ),
      child: Text(
        num.toString(),
        style: context.textTheme.bodyLarge!.copyWith(color: kWhite),
      ),
    );
  }
}
