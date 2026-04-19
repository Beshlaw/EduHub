import 'package:edu_hub/presentation/login/login_screen.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:edu_hub/presentation/resources/extensions.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LoginBackButton extends StatelessWidget {
  const LoginBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        RoutesManger.backReplace(context, LoginScreen.routeName);
      },
      child: Row(
        children: [
          Icon(CupertinoIcons.arrow_left, color: kPrimaryColor, size: 20.h),
          Gap(AppPadding.as8),
          Text(
            context.text.BacktoLogin,
            style: context.textTheme.labelLarge!.copyWith(color: kPrimaryColor),
          ),
        ],
      ),
    );
  }
}
