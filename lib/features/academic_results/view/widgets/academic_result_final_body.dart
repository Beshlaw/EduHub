import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/academic_results/view/widgets/degrees_table.dart';
import 'package:flutter/material.dart';

class AcademicResultFinalBody extends StatelessWidget {
  const AcademicResultFinalBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        DegreesTable(
          tableHeaderText:
              "Fourth Year - Information Systems - Faculty of Computers and Information 2024-2025",
          tableHead1: context.text.Course,
          tableHead2: context.text.Grade,
          tableHead3: context.text.Rating,
          degrees: [],
        ),
      ],
    );
  }
}
