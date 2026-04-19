import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/shadows.dart';
import 'package:flutter/cupertino.dart';

class ContainerBigShadow extends StatelessWidget {
  const ContainerBigShadow({
    super.key,
    required this.child,
    required this.isStrocked,
  });
  final Widget child;
  final bool isStrocked;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppPadding.as16,
        vertical: AppPadding.as16,
      ),
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        border: isStrocked ? Border.all(color: kDescription) : null,
        borderRadius: BorderRadius.circular(AppRadius.as16),
        boxShadow: kBigShadow,
        color: kWhite,
      ),
      child: child,
    );
  }
}
