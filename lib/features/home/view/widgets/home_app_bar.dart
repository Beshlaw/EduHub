import 'package:edu_hub/features/app/viewmodel/app_preferences_cubit.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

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
          onTap: () {
            // OLD UI LOGIC (commented as requested):
            // final String lang = kLocale == kEngLocale
            //     ? kArabicLocale
            //     : kEngLocale;
            // final SharedPreferences prefs =
            //     await SharedPreferences.getInstance();
            // await prefs.setString('locale', lang);
            // if (context.mounted) {
            //   Phoenix.rebirth(context);
            // }
            context.read<AppPreferencesCubit>().toggleLocale();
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
