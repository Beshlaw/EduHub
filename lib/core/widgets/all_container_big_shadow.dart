import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/constants/shadows.dart';
import 'package:flutter/material.dart';

class AllContainerBigShadow extends StatelessWidget {
  const AllContainerBigShadow({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppPadding.as16),
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(AppRadius.as16),
        boxShadow: kBigShadow,
      ),
      child: child,
    );
  }
}
