import 'package:flutter/cupertino.dart';

class AcademicResultSelectorModel {
  final String title;
  final String subTitle;
  final IconData icon;
  final Color color;
  final void Function() onTap;

  AcademicResultSelectorModel({
    required this.title,
    required this.subTitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
