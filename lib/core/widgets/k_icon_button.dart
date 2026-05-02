import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';

class KIconButton extends StatelessWidget {
  const KIconButton({
    super.key,
    required this.onTap,
    required this.color,
    required this.icon,
  });
  final void Function() onTap;
  final Color color;
  final Icon icon;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppPadding.as10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.as10),
        ),
        child: icon,
      ),
    );
  }
}
