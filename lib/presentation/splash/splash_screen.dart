import 'package:edu_hub/presentation/onboarding/onboarding_screen.dart';
import 'package:edu_hub/presentation/resources/images_provider.dart';
import 'package:edu_hub/presentation/resources/routes_manger.dart';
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
          ? RoutesManger.toReplace(context, OnboardingScreen.routeName)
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
