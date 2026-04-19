import 'package:edu_hub/presentation/home/home_screen.dart';
import 'package:edu_hub/presentation/profile/widgets/button_with_icon.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

AppBar customAllAppBar(BuildContext context, String title) {
  return AppBar(
    title: Text(
      title,
      style: context.textTheme.headlineLarge!.copyWith(color: kTitleText),
    ),
    backgroundColor: kWhite,
    actions: [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: AppPadding.as16),
        child: ButtonWithIcon(
          onTap: () {
            RoutesManger.toReplace(context, HomeScreen.routeName);
          },
          icon: CupertinoIcons.home,
        ),
      ),
    ],
  );
}
