import 'package:edu_hub/Models/student_services_model.dart';
import 'package:edu_hub/core/helpers.dart';
import 'package:edu_hub/presentation/floatiang_chat_button/floatiang_chat_button.dart';
import 'package:edu_hub/presentation/home/widgets/ai_grid.dart';
import 'package:edu_hub/presentation/home/widgets/home_app_bar.dart';
import 'package:edu_hub/presentation/home/widgets/insights_grid.dart';
import 'package:edu_hub/presentation/home/widgets/services_grid_builder.dart';
import 'package:edu_hub/presentation/profile/profile_screen.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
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
        height: AppHights.as64,
        appBarChild: CustomAppBar(
          profileOnTap: () {
            RoutesManger.to(context, ProfileScreen.routeName);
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
