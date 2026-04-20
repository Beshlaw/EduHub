import 'package:edu_hub/core/cubits/cubit/signup_navigator_counter_cubit.dart';
import 'package:edu_hub/core/constants/helpers.dart';
import 'package:edu_hub/core/routing/app_router.dart';
import 'package:edu_hub/generated/l10n.dart';
import 'package:edu_hub/presentation/academic_achievements/academic_achievements_screen.dart';
import 'package:edu_hub/presentation/ai_assistant/ai_assistant_screen.dart';
import 'package:edu_hub/presentation/forgot_password/forget_password_screen.dart';
import 'package:edu_hub/presentation/home/home_screen.dart';
import 'package:edu_hub/presentation/login/login_screen.dart';
import 'package:edu_hub/presentation/onboarding/onboarding_screen.dart';
import 'package:edu_hub/presentation/profile/profile_screen.dart';
import 'package:edu_hub/presentation/quizzes/quizzes_screen.dart';
import 'package:edu_hub/presentation/quizzes/screen/quizzes_questions_screen.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/core/theme/theme_data.dart';
import 'package:edu_hub/presentation/signup/signup_screen.dart';
import 'package:edu_hub/presentation/smart_summaries/smart_summaries_screen.dart';
import 'package:edu_hub/presentation/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyApp extends StatefulWidget {
  const MyApp._internal();
  factory MyApp() => MyApp._internal();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isloading = false;
  void loadLocale() async {
    setState(() {
      isloading = true;
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    kLocale = prefs.getString('locale') ?? kEngLocale;
    setState(() {
      isloading = false;
    });
  }

  @override
  void initState() {
    loadLocale();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return isloading
        ? LoadingScreen()
        : ScreenUtilInit(
            designSize: const Size(414, 852),
            builder: (context, child) => BlocProvider(
              create: (context) => SignupNavigatorCounterCubit(),
              child: MaterialApp(
                // routes: {
                //   SplashScreen.routeName: (context) => SplashScreen(),
                //   LoginScreen.routeName: (context) => LoginScreen(),
                //   OnboardingScreen.routeName: (context) => OnboardingScreen(),
                //   SignupScreen.routeName: (context) => SignupScreen(),
                //   HomeScreen.routeName: (context) => HomeScreen(),
                //   ProfileScreen.routeName: (context) => ProfileScreen(),
                //   ForgetPasswordScreen.routeName: (context) =>
                //       ForgetPasswordScreen(),
                //   AiAssistantScreen.routeName: (context) => AiAssistantScreen(),
                //   QuizzesScreen.routeName: (context) => QuizzesScreen(),
                //   SmartSummariesScreen.routeName: (context) =>
                //       SmartSummariesScreen(),
                //   AcademicAchievementsScreen.routeName: (context) =>
                //       AcademicAchievementsScreen(),
                //   QuizzesQuestionsScreen.routeName: (context) =>
                //       QuizzesQuestionsScreen(),
                // },
                locale: Locale(kLocale),
                localizationsDelegates: [
                  S.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: S.delegate.supportedLocales,
                title: 'EduHub',
                debugShowCheckedModeBanner: false,
                onGenerateRoute: AppRouter().generateRoute,
                theme: getAppTheme(context),
                initialRoute: SplashScreen.routeName,
              ),
            ),
          );
  }
}

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 852),
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: Image.asset(KImagesProvider.kIconLogo, height: 100.h),
          ),
        ),
      ),
    );
  }
}
