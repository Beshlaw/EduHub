import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:flutter/material.dart';

class DailogShape extends StatelessWidget {
  const DailogShape({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.as6),
      ),
      backgroundColor: kWhite,
      child: Padding(padding: EdgeInsets.all(AppPadding.as24), child: child),
    );
  }
}
