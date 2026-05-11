import 'package:flutter/material.dart';

class AcademicAchievementsModel {
  final IconData icon;
  final Color color;
  final String title;
  String value;
  String valueLimit;
  final String? measurementUnit;
  AcademicAchievementsModel({
    required this.icon,
    required this.title,
    this.value = '0',
    this.valueLimit = '0',
    this.measurementUnit,
    required this.color,
  });
}
