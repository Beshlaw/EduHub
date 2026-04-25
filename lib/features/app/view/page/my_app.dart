import 'package:edu_hub/core/services/locale_service.dart';
import 'package:edu_hub/core/routing/app_router.dart';
import 'package:edu_hub/features/app/viewmodel/app_preferences_cubit.dart';
import 'package:edu_hub/generated/l10n.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/core/theme/theme_data.dart';
import 'package:edu_hub/features/splash/view/pages/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyApp extends StatefulWidget {
  const MyApp._internal();
  factory MyApp() => MyApp._internal();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // OLD UI LOGIC (commented as requested):
  // bool isLoading = false;
  // void loadLocale() async {
  //   setState(() {
  //     isLoading = true;
  //   });
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   kLocale = prefs.getString('locale') ?? kEngLocale;
  //   setState(() {
  //     isLoading = false;
  //   });
  // }
  late final AppPreferencesCubit _appPreferencesCubit;

  @override
  void initState() {
    _appPreferencesCubit = AppPreferencesCubit(LocaleService());
    _appPreferencesCubit.loadLocale();
    super.initState();
  }

  @override
  void dispose() {
    _appPreferencesCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // OLD UI LOGIC (commented as requested):
    // return isLoading
    //     ? LoadingScreen()
    //     : ScreenUtilInit(
    //         designSize: const Size(414, 852),
    //         builder: (context, child) => MultiBlocProvider(
    //           providers: [
    //             BlocProvider(
    //               create: (context) => SignupNavigatorCounterCubit(),
    //             ),
    //             BlocProvider(create: (context) => TimerCubit()),
    //           ],
    //           child: MaterialApp(
    //             locale: Locale(kLocale),
    //             ...
    //           ),
    //         ),
    //       );
    return BlocProvider.value(
      value: _appPreferencesCubit,
      child: BlocBuilder<AppPreferencesCubit, AppPreferencesState>(
        builder: (context, state) {
          return state.isLoading
              ? LoadingScreen()
              : ScreenUtilInit(
                  designSize: const Size(414, 852),
                  builder: (context, child) => MaterialApp(
                    locale: Locale(state.locale),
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
                );
        },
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
