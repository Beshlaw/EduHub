import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/features/academic_achievements/view/widgets/a_a_container.dart';
import 'package:edu_hub/features/academic_achievements/viewmodel/academic_achievements_viewmodel.dart';
import 'package:flutter/material.dart';

class AcademicAchievementsScreen extends StatelessWidget {
  const AcademicAchievementsScreen({super.key});
  static const String routeName = '/academic-achievements';
  @override
  Widget build(BuildContext context) {
    final viewmodel = AcademicAchievementsViewmodel.getAcademicAchievements(
      context,
    );
    return Scaffold(
      appBar: customAllAppBar(context, context.text.AcademicAchievements),
      body: ListView(
        padding: EdgeInsets.all(AppPadding.as24),
        children: List.generate(
          viewmodel.length,
          (index) => AAContainer(item: viewmodel[index]),
        ),
      ),
    );
  }
}
