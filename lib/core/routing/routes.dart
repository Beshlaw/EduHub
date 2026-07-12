import 'package:edu_hub/features/academic_achievements/view/pages/academic_achievements_screen.dart';
import 'package:edu_hub/features/academic_results/view/pages/academic_results_screen.dart';
import 'package:edu_hub/features/academic_results/viewmodel/academic_result_cubit.dart';
import 'package:edu_hub/features/ai_assistant/view/pages/ai_assistant_screen.dart';
import 'package:edu_hub/features/auth/view/screens/login_screen.dart';
import 'package:edu_hub/features/auth/view/screens/signup_screen.dart';
import 'package:edu_hub/features/auth/viewmodel/login/login_cubit.dart';
import 'package:edu_hub/features/auth/viewmodel/signup/cubit/sign_up_cubit.dart';
import 'package:edu_hub/features/fees/view/pages/fees_screen.dart';
import 'package:edu_hub/features/fees/view/pages/payment_screen.dart';
import 'package:edu_hub/features/fees/viewmodel/payment/payment_cubit.dart';
import 'package:edu_hub/features/forgot_password/view/pages/forget_password_screen.dart';
import 'package:edu_hub/features/forgot_password/viewmodel/forgot_password_cubit.dart';
import 'package:edu_hub/features/home/view/pages/home_screen.dart';
import 'package:edu_hub/features/home/viewmodel/cubit/dashboard_cubit.dart';
import 'package:edu_hub/features/onboarding/view/pages/onboarding_screen.dart';
import 'package:edu_hub/features/profile/view/pages/profile_screen.dart';
import 'package:edu_hub/features/profile/viewmodel/profile_cubit.dart';
import 'package:edu_hub/features/profile/viewmodel/profile_data_cubit.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_answers_screen.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_questions_screen.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_screen.dart';
import 'package:edu_hub/features/quizzes/viewmodel/quiz/quiz_cubit.dart';
import 'package:edu_hub/features/quizzes/viewmodel/timer/timer_cubit.dart';
import 'package:edu_hub/features/smart_summaries/view/pages/smart_summaries_screen.dart';
import 'package:edu_hub/features/smart_summaries/viewmodel/smart_summaries_cubit.dart';
import 'package:edu_hub/features/splash/view/pages/splash_screen.dart';
import 'package:edu_hub/features/splash/viewmodel/splash_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class Routes {
  static Map<String, Widget Function()> routes = {
    SplashScreen.routeName: () => BlocProvider(
      create: (context) => SplashCubit(),
      child: const SplashScreen(),
    ),
    OnboardingScreen.routeName: () => const OnboardingScreen(),
    LoginScreen.routeName: () => BlocProvider(
      create: (context) => LoginCubit(),
      child: const LoginScreen(),
    ),
    SignupScreen.routeName: () => MultiBlocProvider(
      providers: [BlocProvider(create: (context) => SignUpCubit())],
      child: const SignupScreen(),
    ),
    ForgetPasswordScreen.routeName: () => BlocProvider(
      create: (context) => ForgotPasswordCubit(),
      child: const ForgetPasswordScreen(),
    ),
    AcademicAchievementsScreen.routeName: () =>
        const AcademicAchievementsScreen(),
    AiAssistantScreen.routeName: () => const AiAssistantScreen(),
    HomeScreen.routeName: () => BlocProvider(
      create: (context) => DashboardCubit(),
      child: HomeScreen(),
    ),
    ProfileScreen.routeName: () => MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProfileCubit()),
        BlocProvider(create: (context) => ProfileDataCubit()),
      ],
      child: const ProfileScreen(),
    ),
    QuizzesScreen.routeName: () => const QuizzesScreen(),
    SmartSummariesScreen.routeName: () => BlocProvider(
      create: (context) => SmartSummariesCubit(),
      child: const SmartSummariesScreen(),
    ),
    QuizzesQuestionsScreen.routeName: () => MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TimerCubit()),
        BlocProvider(create: (context) => QuizCubit()),
      ],
      child: const QuizzesQuestionsScreen(),
    ),
    QuizzesAnswersScreen.routeName: () => BlocProvider(
      create: (context) => QuizCubit(),
      child: QuizzesAnswersScreen(),
    ),
    FeesScreen.routeName: () => const FeesScreen(),
    PaymentScreen.routeName: () => BlocProvider(
      create: (context) => PaymentCubit(),
      child: PaymentScreen(),
    ),
    AcademicresultsScreen.routeName: () => BlocProvider(
      create: (context) => AcademicResultCubit(),
      child: AcademicresultsScreen(),
    ),
  };
}
