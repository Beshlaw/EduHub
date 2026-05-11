import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/academic_achievements/model/academic_achievements_model.dart';
import 'package:flutter/material.dart';

class AcademicAchievementsViewmodel {
  static List<AcademicAchievementsModel> getAcademicAchievements(
    BuildContext context,
  ) {
    return [
      AcademicAchievementsModel(
        icon: Icons.calendar_month_outlined,
        title: context.text.AttendanceDays,
        value: '0',
        valueLimit: '0',
        measurementUnit: context.text.Days,
        color: kPrimaryColor,
      ),
      AcademicAchievementsModel(
        icon: Icons.grade_outlined,
        title: context.text.TotalGrades,
        value: '0',
        valueLimit: '0',
        measurementUnit: context.text.points,
        color: kDarkGreen,
      ),
      AcademicAchievementsModel(
        icon: Icons.calendar_month_outlined,
        title: context.text.SessionAttendance,
        value: '0',
        valueLimit: '0',
        color: kPurple,
      ),
      AcademicAchievementsModel(
        icon: Icons.fact_check_outlined,
        title: context.text.CompletedQuizzes,
        value: '0',
        valueLimit: '0',
        measurementUnit: context.text.Quizzes,
        color: kPersonalDataColor,
      ),
      AcademicAchievementsModel(
        icon: Icons.show_chart_outlined,
        title: context.text.RemainingQuizzes,
        value: '0',
        valueLimit: '0',
        measurementUnit: context.text.Quizzes,
        color: kOrange,
      ),
    ];
  }
}
