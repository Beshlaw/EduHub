import 'package:edu_hub/features/home/model/student_services_model.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/widgets/floating_chat_button/floating_chat_button.dart';
import 'package:edu_hub/features/home/view/widgets/ai_grid.dart';
import 'package:edu_hub/features/home/view/widgets/home_app_bar.dart';
import 'package:edu_hub/features/home/view/widgets/insights_grid.dart';
import 'package:edu_hub/features/home/view/widgets/services_grid_builder.dart';
import 'package:edu_hub/features/profile/view/pages/profile_screen.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  @override
  Widget build(BuildContext context) {
    List<StudentServicesModel> studentServices = [];
    studentServices = getStudentServicesList(context);
    return Scaffold(
      appBar: HomeAppBar(
        height: AppHeights.as64,
        appBarChild: CustomAppBar(
          profileOnTap: () {
            RoutesManager.to(context, ProfileScreen.routeName);
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: AppPadding.as24,
            horizontal: AppPadding.as16,
          ),
          child: Stack(
            children: [
              ListView(
                children: [
                  Text(
                    context.text.WelcometoStudentPortal,
                    style: context.textTheme.headlineLarge!.copyWith(
                      color: kTitleText,
                    ),
                  ),
                  Gap(AppPadding.as12),
                  Text(
                    context.text.Choosefromtheservices,
                    style: context.textTheme.bodySmall!.copyWith(
                      color: kDescription,
                    ),
                  ),
                  Gap(AppPadding.as16),
                  InsightsGrid(),
                  Gap(AppPadding.as24),
                  Text(
                    context.text.AITools,
                    style: context.textTheme.headlineLarge!.copyWith(
                      color: kTitleText,
                    ),
                  ),
                  Gap(AppPadding.as24),
                  AiGrid(),
                  Gap(AppPadding.as24),
                  Text(
                    context.text.StudentServices,
                    style: context.textTheme.headlineLarge!.copyWith(
                      color: kTitleText,
                    ),
                  ),
                  Gap(AppPadding.as24),
                  ServicesGridBuilder(studentServices: studentServices),
                ],
              ),
              FloatingChatButton(),
            ],
          ),
        ),
      ),
    );
  }
}
