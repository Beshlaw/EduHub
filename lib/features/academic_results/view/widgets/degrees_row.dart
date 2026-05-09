import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:flutter/material.dart';

class DegreesRow extends StatelessWidget {
  const DegreesRow({
    super.key,
    required this.text1,
    required this.text2,
    required this.text3,
    required this.color,
  });
  final String text1;
  final String text2;
  final String? text3;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as12,
        vertical: AppPadding.as16,
      ),
      color: color,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text1, style: context.textTheme.displayMedium),
          Text(text2, style: context.textTheme.displayMedium),
          text3 != null
              ? Text(text3!, style: context.textTheme.displayMedium)
              : SizedBox(),
        ],
      ),
    );
  }
}
