import 'package:flutter/material.dart';

class StudentServicesModel {
  final String title;
  final IconData icon;
  final void Function() onTap;
  final Color color;
  StudentServicesModel({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
