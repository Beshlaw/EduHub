import 'package:edu_hub/core/constants/app_constants.dart';
import 'package:edu_hub/core/utils/app_shared_preferences.dart';
import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:edu_hub/features/onboarding/view/pages/onboarding_screen.dart';
import 'package:edu_hub/features/splash/viewmodel/splash_cubit.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    context.read<SplashCubit>().start();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state.navigateToOnboarding) {
          if (AppPreferences().getData(AppConstants.token) != null) {
            context.read<SplashCubit>().consumeNavigation();
            RoutesManager.toReplace(context, HomeScreen.routeName);
          } else {
            context.read<SplashCubit>().consumeNavigation();
            RoutesManager.toReplace(context, OnboardingScreen.routeName);
          }
        }
      },
      child: Scaffold(
        body: Center(
          child: Image.asset(KImagesProvider.kIconLogo, height: 100.h),
        ),
      ),
    );
  }
}
