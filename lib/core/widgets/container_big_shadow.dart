import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/constants/shadows.dart';
import 'package:flutter/cupertino.dart';

class ContainerBigShadow extends StatelessWidget {
  const ContainerBigShadow({
    super.key,
    required this.child,
    required this.isStroked,
  });
  final Widget child;
  final bool isStroked;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as16,
      ),
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        border: isStroked ? Border.all(color: kDescription) : null,
        borderRadius: BorderRadius.circular(AppRadius.as16),
        boxShadow: kBigShadow,
        color: kWhite,
      ),
      child: child,
    );
  }
}
