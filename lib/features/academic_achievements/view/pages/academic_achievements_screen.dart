import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:flutter/material.dart';

class AcademicAchievementsScreen extends StatelessWidget {
  const AcademicAchievementsScreen({super.key});
  static const String routeName = '/academic-achievements';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAllAppBar(context, context.text.AcademicAchievements),
      body: const Center(child: Text('Academic Achievements Screen')),
    );
  }
}
