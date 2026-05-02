import 'package:flutter/material.dart';

class FeesInfoModel {
  final String title;
  final String amount;
  final Color color;
  final IconData icon;
  final String description;

  FeesInfoModel({
    required this.title,
    required this.amount,
    required this.color,
    required this.icon,
    required this.description,
  });
}
