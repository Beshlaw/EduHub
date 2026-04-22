import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:flutter/material.dart';

class KSmallIndicator extends StatelessWidget {
  const KSmallIndicator({super.key, required this.isSelected});
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: isSelected ? kPrimaryColor : kGrey,
      ),
      height: AppHeights.as8,
      width: isSelected ? AppWidths.as32 : AppWidths.as8,
    );
  }
}
