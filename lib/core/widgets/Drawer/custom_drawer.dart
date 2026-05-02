import 'package:edu_hub/features/home/model/ai_services_model.dart';
import 'package:edu_hub/features/home/model/student_services_model.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/widgets/home_icon_box.dart';
import 'package:edu_hub/features/profile/view/pages/profile_screen.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    List<AiServicesModel> aiServices = getAiServicesList(context);
    List<StudentServicesModel> studentServices = getStudentServicesList(
      context,
    );
    return Drawer(
      child: ListView(
        children: [
          KDrawerHeader(),
          DrawerDivider(title: context.text.AITools),
          DrawerListGenerator(list: aiServices, withColor: false),
          DrawerDivider(title: context.text.StudentServices),
          DrawerListGenerator(list: studentServices, withColor: true),
        ],
      ),
    );
  }
}

class DrawerListGenerator extends StatelessWidget {
  const DrawerListGenerator({
    super.key,
    required this.list,
    required this.withColor,
  });

  final List<dynamic> list;
  final bool withColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        list.length,
        (index) => ListTile(
          onTap: () {
            if (list[index] is AiServicesModel) {
              RoutesManager.to(
                context,
                (list[index] as AiServicesModel).routeName,
              );
              return;
            }
            if (list[index] is StudentServicesModel) {
              RoutesManager.to(
                context,
                (list[index] as StudentServicesModel).route,
              );
              return;
            }
          },
          leading: HomeIconBox(
            color: withColor ? list[index].color : kPrimaryColor,
            icon: list[index].icon,
          ),
          title: Text(
            list[index].title,
            style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
          ),
        ),
      ),
    );
  }
}

class KDrawerHeader extends StatelessWidget {
  const KDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: kPrimaryColor),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: kWhite,
          child: Icon(Icons.person, color: kPrimaryColor),
        ),
        title: Text(
          'data',
          style: context.textTheme.bodyMedium!.copyWith(color: kWhite),
        ),
        subtitle: Text(
          'data',
          style: context.textTheme.displaySmall!.copyWith(color: kWhite),
        ),
        trailing: IconButton(
          onPressed: () {
            RoutesManager.toReplace(context, ProfileScreen.routeName);
          },
          icon: Icon(Icons.arrow_forward_rounded, color: kWhite),
        ),
      ),
    );
  }
}

class DrawerDivider extends StatelessWidget {
  const DrawerDivider({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppPadding.as16,
        horizontal: AppPadding.as24,
      ),
      child: Row(
        children: [
          Container(
            width: AppWidths.as32,
            height: AppHeights.as4,
            decoration: BoxDecoration(
              gradient: kGradient1,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          Gap(AppWidths.as8),
          Text(
            title,
            style: context.textTheme.bodyMedium!.copyWith(color: kBodyText),
          ),
        ],
      ),
    );
  }
}
