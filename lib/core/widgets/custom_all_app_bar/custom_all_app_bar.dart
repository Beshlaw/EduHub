import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:edu_hub/core/widgets/button_with_icon.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

AppBar customAllAppBar(
  BuildContext context,
  String title, {
  void Function()? onPressed,
}) {
  return AppBar(
    leading: onPressed == null
        ? null
        : IconButton(
            onPressed: onPressed,
            icon: const Icon(Icons.arrow_back, color: kPrimaryColor),
          ),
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
            RoutesManager.backReplace(context, HomeScreen.routeName);
          },
          icon: CupertinoIcons.home,
        ),
      ),
    ],
  );
}
