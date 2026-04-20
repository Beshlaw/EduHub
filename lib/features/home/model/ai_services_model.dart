import 'package:flutter/material.dart';

class AiServicesModel {
  final String title;
  final IconData icon;
  final void Function() onTap;

  AiServicesModel({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}
