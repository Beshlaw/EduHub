import 'package:edu_hub/core/helpers.dart';
import 'package:edu_hub/presentation/resources/app_sizes.dart';
import 'package:edu_hub/presentation/resources/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeAppBar extends StatelessWidget implements PreferredSize {
  const HomeAppBar({
    super.key,
    required this.height,
    required this.appBarChild,
  });

  final double height;
  final Widget appBarChild;

  @override
  Widget get child => appBarChild;

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final double deviceWidth = MediaQuery.sizeOf(context).width;
    return SafeArea(
      child: Container(
        width: deviceWidth,
        height: height,
        color: kWhite,
        child: appBarChild,
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.profileOnTap});
  final void Function() profileOnTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Image.asset('assets/imgs/EduHubF-02.png', height: 32.h),
      actions: [
        Gap(AppPadding.as16),
        InkWell(
          onTap: () async {
            final String lang = kLocale == kEngLocale
                ? kArabicLocale
                : kEngLocale;
            final SharedPreferences prefs =
                await SharedPreferences.getInstance();
            await prefs.setString('locale', lang);
            if (context.mounted) {
              Phoenix.rebirth(context);
            }
          },
          child: Container(
            padding: EdgeInsets.all(AppPadding.as10),
            decoration: BoxDecoration(
              border: Border.all(color: kDescription, width: 2),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(CupertinoIcons.globe, color: kDescription),
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(CupertinoIcons.bell, color: kBlack),
        ),
        InkWell(
          onTap: profileOnTap,
          child: Container(
            padding: EdgeInsets.all(AppPadding.as10),
            decoration: BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(CupertinoIcons.person, color: kWhite),
          ),
        ),
        Gap(AppPadding.as16),
      ],
    );
  }
}
