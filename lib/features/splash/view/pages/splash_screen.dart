import 'package:edu_hub/features/onboarding/view/pages/onboarding_screen.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3)).then(
      (value) => mounted
          ? RoutesManager.toReplace(context, OnboardingScreen.routeName)
          : null,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(KImagesProvider.kIconLogo, height: 100.h),
      ),
    );
  }
}
