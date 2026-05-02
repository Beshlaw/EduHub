import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/container_header_with_gradient.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quizzes_body.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quizzes_header.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuizzesScreen extends StatelessWidget {
  const QuizzesScreen({super.key});
  static String routeName = '/quizzes';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: customAllAppBar(context, context.text.Quizzes),
      body: Padding(
        padding: EdgeInsets.all(AppPadding.as24),
        child: ListView(
          children: [
            QuizzesHeader(),
            Gap(AppPadding.as24),
            ContainerHeaderWithGradient(
              title: context.text.WelcometotheSmartQuiz,
              subTitle: context.text.Completethequizwithinthe,
            ),
            QuizzesBody(),
          ],
        ),
      ),
    );
  }
}
