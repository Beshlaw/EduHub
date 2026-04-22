import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:flutter/material.dart';

class QuizzesAnswersScreen extends StatelessWidget {
  const QuizzesAnswersScreen({super.key});
  static String routeName = '/quizzes_answers';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAllAppBar(context, context.text.Quizzes),
      drawer: CustomDrawer(),
    );
  }
}
