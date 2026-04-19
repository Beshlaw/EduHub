import 'package:edu_hub/presentation/home/widgets/custom_list_tile.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/shadows.dart';
import 'package:flutter/material.dart';

class HomeTopContainer extends StatelessWidget {
  const HomeTopContainer({
    super.key,
    required this.title,
    this.subtitle,
    required this.color,
    required this.icon,
  });
  final String title;
  final String? subtitle;
  final Color color;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppPadding.as4),
      padding: EdgeInsets.all(AppPadding.as12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.as16),
        color: kWhite,
        boxShadow: kSmallShadow,
      ),
      child: CustomListTile(
        title: title,
        subtitle: subtitle,
        color: color,
        icon: icon,
      ),
    );
  }
}
