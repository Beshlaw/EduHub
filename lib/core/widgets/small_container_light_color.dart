import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';

class SmallContainerLightColor extends StatelessWidget {
  const SmallContainerLightColor({
    super.key,
    required this.color,
    required this.child,
  });
  final Color color;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color.withAlpha(50),
        borderRadius: BorderRadius.circular(AppRadius.as14),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as8,
        vertical: AppPadding.as4,
      ),
      child: child,
    );
  }
}
