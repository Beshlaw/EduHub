import 'package:edu_hub/presentation/academic_achievements/academic_achievements_screen.dart';
import 'package:edu_hub/presentation/ai_assistant/ai_assistant_screen.dart';
import 'package:edu_hub/presentation/forgot_password/forget_password_screen.dart';
import 'package:edu_hub/presentation/home/home_screen.dart';
import 'package:edu_hub/presentation/login/login_screen.dart';
import 'package:edu_hub/presentation/onboarding/onboarding_screen.dart';
import 'package:edu_hub/presentation/profile/profile_screen.dart';
import 'package:edu_hub/presentation/quizzes/quizzes_screen.dart';
import 'package:edu_hub/presentation/signup/signup_screen.dart';
import 'package:edu_hub/presentation/smart_summaries/smart_summaries_screen.dart';
import 'package:edu_hub/presentation/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class Routes {
  static Map<String, Widget Function()> routes = {
    SplashScreen.routeName: () => const SplashScreen(),
    OnboardingScreen.routeName: () => const OnboardingScreen(),
    LoginScreen.routeName: () => const LoginScreen(),
    SignupScreen.routeName: () => const SignupScreen(),
    ForgetPasswordScreen.routeName: () => const ForgetPasswordScreen(),
    AcademicAchievementsScreen.routeName: () =>
        const AcademicAchievementsScreen(),
    AiAssistantScreen.routeName: () => const AiAssistantScreen(),
    HomeScreen.routeName: () => const HomeScreen(),
    ProfileScreen.routeName: () => const ProfileScreen(),
    QuizzesScreen.routeName: () => const QuizzesScreen(),
    SmartSummariesScreen.routeName: () => const SmartSummariesScreen(),
  };
}
