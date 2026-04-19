import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/shadows.dart';
import 'package:flutter/material.dart';

class AuthContainer extends StatelessWidget {
  const AuthContainer({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 600),
      margin: EdgeInsets.symmetric(
        horizontal: AppPadding.as32,
        vertical: AppPadding.as16,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as24,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as24),
        color: kWhite.withAlpha(240),
        boxShadow: kBigShadow,
      ),
      child: child,
    );
  }
}
