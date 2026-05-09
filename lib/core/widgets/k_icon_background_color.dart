import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';

class KIconBackgroundColor extends StatelessWidget {
  const KIconBackgroundColor({
    super.key,
    required this.color,
    required this.icon,
  });
  final Color color;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.as16),
      decoration: BoxDecoration(
        color: color.withAlpha(40),

        borderRadius: BorderRadius.circular(AppRadius.as12),
      ),
      child: Icon(icon, color: color, size: AppHeights.as32),
    );
  }
}
