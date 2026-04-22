import 'package:edu_hub/features/academic_achievements/view/pages/academic_achievements_screen.dart';
import 'package:edu_hub/features/ai_assistant/view/pages/ai_assistant_screen.dart';
import 'package:edu_hub/features/forgot_password/view/pages/forget_password_screen.dart';
import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/features/onboarding/view/pages/onboarding_screen.dart';
import 'package:edu_hub/features/profile/view/pages/profile_screen.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_answers_screen.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_questions_screen.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_screen.dart';
import 'package:edu_hub/features/auth/view/screens/signup_screen.dart';
import 'package:edu_hub/features/smart_summaries/view/pages/smart_summaries_screen.dart';
import 'package:edu_hub/features/splash/view/pages/splash_screen.dart';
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
    QuizzesQuestionsScreen.routeName: () => const QuizzesQuestionsScreen(),
    QuizzesAnswersScreen.routeName: () => const QuizzesAnswersScreen(),
  };
}
