# EduHub Graduation Project - Flutter Mobile Application Section

> **Note for Graduation Book Integration:**
> This file documents the Flutter mobile application part of EduHub.

---

## Part of Chapter 3: System Analysis and Architecture (Flutter Application)

The Flutter application is the student-facing client in EduHub.  
It provides:

- Authentication and account recovery.
- Student service access (fees, results, profile).
- AI-facing educational modules (AI assistant, quizzes, smart summaries).
- Bilingual user interface (Arabic/English) with persisted language preference.

The project follows a **feature-based MVVM + Cubit architecture**:

- `core/` for shared infrastructure (routing, constants, reusable widgets, persistence, services).
- `features/` for domain modules (auth, onboarding, home, quizzes, fees, profile, etc.).
- `l10n/` and `generated/` for localization resources and generated translation bindings.

### 3.X.1 Technology Stack (Flutter App)

The application is implemented with:

- `flutter` as UI framework.
- `flutter_bloc` for state management.
- `dio` for API layer abstraction.
- `shared_preferences` for local persistence.
- `flutter_localizations` + `intl` + `.arb` resources for multilingual support.
- `flutter_screenutil` for responsive UI scaling.
- `flutter_phoenix` for controlled app-level restart patterns.

---

## Part of Chapter 4: System Design (Flutter App Design)

### 4.X.1 Application Bootstrap and Initialization

File: `lib/main.dart`
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreferences().init();
  runApp(Phoenix(child: MyApp()));
}
```

**Implementation Details:**
- The app guarantees framework initialization before any async setup.
- `SharedPreferences` is initialized before rendering to avoid null preference reads.
- Root rendering is wrapped with `Phoenix` to support full-app rebirth behavior when needed.

### 4.X.2 Root Composition, Localization Binding, and Route Generator

File: `lib/features/app/view/page/my_app.dart`
```dart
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
                onGenerateRoute: AppRouter().generateRoute,
                initialRoute: SplashScreen.routeName,
              ),
            );
    },
  ),
);
```

**Implementation Details:**
- Locale lives in `AppPreferencesCubit` state, so language changes are propagated globally.
- `ScreenUtilInit` standardizes responsive sizing against one design baseline.
- Route creation is delegated to a central router for consistency.

### 4.X.3 Routing Strategy and Per-Screen State Provisioning

File: `lib/core/routing/routes.dart`
```dart
class Routes {
  static Map<String, Widget Function()> routes = {
    SplashScreen.routeName: () => BlocProvider(
      create: (context) => SplashCubit(),
      child: const SplashScreen(),
    ),
    LoginScreen.routeName: () => BlocProvider(
      create: (context) => LoginCubit(),
      child: const LoginScreen(),
    ),
    SignupScreen.routeName: () => MultiBlocProvider(
      providers: [BlocProvider(create: (context) => SignUpCubit())],
      child: const SignupScreen(),
    ),
    QuizzesQuestionsScreen.routeName: () => MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TimerCubit()),
        BlocProvider(create: (context) => QuizCubit()),
      ],
      child: const QuizzesQuestionsScreen(),
    ),
  };
}
```

**Implementation Details:**
- Route map binds each screen to the required Cubit scope.
- Multi-Cubit injection is used where workflows have independent concerns (quiz progress + timer).

### 4.X.4 Navigation Utility Layer

File: `lib/core/routing/routes_manager.dart`
```dart
class RoutesManager {
  static void to(BuildContext context, String routeName) {
    Navigator.pushNamed(context, routeName);
  }

  static void toReplace(BuildContext context, String routeName) {
    Navigator.pushReplacementNamed(context, routeName);
  }

  static void back(BuildContext context) {
    Navigator.pop(context);
  }
}
```

**Implementation Details:**
- A thin routing utility centralizes common navigation primitives.
- Feature screens call one shared abstraction instead of direct repetitive Navigator usage.

### 4.X.5 Persistent Locale Design

File: `lib/features/app/viewmodel/app_preferences_cubit.dart`
```dart
Future<void> toggleLocale() async {
  final String nextLocale = state.locale == kEngLocale
      ? kArabicLocale
      : kEngLocale;
  await _localeService.saveLocale(nextLocale);
  kLocale = nextLocale;
  emit(state.copyWith(locale: nextLocale, isLoading: false));
}
```

File: `lib/core/services/locale_service.dart`
```dart
class LocaleService {
  static const String localeKey = 'locale';
  static const String defaultLocale = 'en';

  String getSavedLocale() {
    final Object? saved = AppPreferences().getData(localeKey);
    if (saved is String && saved.isNotEmpty) {
      return saved;
    }
    return defaultLocale;
  }
}
```

**Implementation Details:**
- Locale preference is persisted and restored between sessions.
- Default fallback locale is defined explicitly to avoid ambiguous startup language behavior.

---

## Part of Chapter 5: System Implementation (Flutter Application)

### 5.X.1 Splash and Onboarding Flow

File: `lib/features/splash/viewmodel/splash_cubit.dart`
```dart
Future<void> start() async {
  await Future<void>.delayed(const Duration(seconds: 3));
  emit(state.copyWith(navigateToOnboarding: true));
}
```

File: `lib/features/splash/view/pages/splash_screen.dart`
```dart
if (state.navigateToOnboarding) {
  context.read<SplashCubit>().consumeNavigation();
  RoutesManager.toReplace(context, OnboardingScreen.routeName);
}
```

**Implementation Details:**
- Splash delay is state-driven and decoupled from direct timer logic in UI.
- Navigation is consumed after firing to prevent duplicate transition events.

File: `lib/features/onboarding/view/widgets/onboarding_footer.dart`
```dart
onPressed: () {
  if (currentPage != onboardingPages.length - 1) {
    pageController.nextPage(
      duration: Duration(milliseconds: 600),
      curve: Curves.ease,
    );
  } else {
    RoutesManager.toReplace(context, LoginScreen.routeName);
  }
},
```

**Implementation Details:**
- Onboarding progression is controlled by page index and explicit terminal action.
- Final step routes to authentication entrypoint.

### 5.X.2 Authentication and Account Recovery

File: `lib/features/auth/view/widgets/login_form.dart`
```dart
onPressed: () {
  context.read<LoginCubit>().submitLogin(
    username: _usernameController.text,
    password: _passwordController.text,
  );
}
```

File: `lib/features/auth/viewmodel/login/login_cubit.dart`
```dart
void submitLogin({required String username, required String password}) {
  if (username.trim().isEmpty || password.trim().isEmpty) {
    emit(state.copyWith(
      navigateToHome: false,
      errorMessage: 'Please fill username and password.',
    ));
    return;
  }
  emit(state.copyWith(navigateToHome: true, errorMessage: null));
}
```

**Implementation Details:**
- Input validation is handled in Cubit, not in widget tree branching.
- Login flow emits deterministic states for either error notification or navigation.

File: `lib/features/auth/viewmodel/signup/cubit/sign_up_cubit.dart`
```dart
void goForward() {
  if (state is SignUpPersonal) {
    emit(SignUpGuardian());
  } else if (state is SignUpGuardian) {
    emit(SignUpCredentials());
  } else if (state is SignUpCredentials) {
    emit(SignUpLoading());
    emit(SignUpSubmit(
      name: name,
      nationalID: nationalID,
      email: email,
      phoneNumber: phoneNumber,
      country: country,
      government: government,
      city: city,
      religion: religion,
      gname: gname,
      gNationalID: gNationalID,
      gPhoneNumber: gPhoneNumber,
      gJob: gJob,
      gWorkPlace: gWorkPlace,
      gPassword: password,
    ));
  }
}
```

**Implementation Details:**
- Signup is implemented as a multi-step finite-state flow.
- Collected personal and guardian fields are consolidated in the submit state.

File: `lib/features/forgot_password/viewmodel/forgot_password_cubit.dart`
```dart
void nextStep() {
  if (state.stepIndex < 2) {
    emit(state.copyWith(stepIndex: state.stepIndex + 1));
  }
}

void completeReset() {
  emit(state.copyWith(showSuccessDialog: true));
}
```

**Implementation Details:**
- Password recovery uses controlled step transitions.
- Success dialog is emitted as state event and consumed in UI listener.

### 5.X.3 Home Module and Feature Composition

File: `lib/features/home/view/pages/home_screen.dart`
```dart
List<StudentServicesModel> studentServices = [];
studentServices = getStudentServicesList(context);

...
InsightsGrid(),
AiGrid(),
ServicesGridBuilder(studentServices: studentServices),
FloatingChatButton(),
```

**Implementation Details:**
- Home screen is built from reusable section widgets and model lists.
- Student services and AI services are injected dynamically through localized helper factories.

File: `lib/core/constants/helpers.dart`
```dart
List<AiServicesModel> getAiServicesList(BuildContext context) => [
  AiServicesModel(
    title: context.text.AIAssistant,
    icon: CupertinoIcons.sparkles,
    routeName: AiAssistantScreen.routeName,
  ),
  AiServicesModel(
    title: context.text.Quizzes,
    icon: CupertinoIcons.doc_append,
    routeName: QuizzesScreen.routeName,
  ),
  AiServicesModel(
    title: context.text.SmartSummaries,
    icon: CupertinoIcons.book,
    routeName: SmartSummariesScreen.routeName,
  ),
];
```

**Implementation Details:**
- Feature cards are mapped to their dedicated route names.
- Localized labels are resolved at runtime (`context.text`).

### 5.X.4 Global Drawer and Cross-Feature Access

File: `lib/core/widgets/Drawer/custom_drawer.dart`
```dart
if (list[index] is AiServicesModel) {
  RoutesManager.to(context, (list[index] as AiServicesModel).routeName);
  return;
}
if (list[index] is StudentServicesModel) {
  RoutesManager.to(context, (list[index] as StudentServicesModel).route);
  return;
}
```

**Implementation Details:**
- Drawer acts as a universal navigation gateway for both AI and student-service modules.
- Dynamic list typing enables reuse of one renderer for two service model categories.

### 5.X.5 AI Assistant Presentation Layer

File: `lib/features/ai_assistant/view/pages/ai_assistant_screen.dart`
```dart
return Scaffold(
  drawer: CustomDrawer(),
  appBar: customAllAppBar(context, context.text.AIAssistant),
  body: SafeArea(
    child: Container(
      ...
      child: ChatBody(inScreen: true),
    ),
  ),
);
```

File: `lib/core/widgets/send_message_row.dart`
```dart
SizedBox(
  width: AppWidths.as64,
  height: AppHeights.as48,
  child: ElevatedButton(
    onPressed: null,
    child: Icon(CupertinoIcons.paperplane, color: kWhite),
  ),
),
```

**Implementation Details:**
- The assistant UI is integrated as both full screen and floating expandable panel.
- Current implementation is primarily presentational, and send action is intentionally disabled in UI (`onPressed: null`) pending backend chat wiring.

### 5.X.6 Smart Summaries Module

File: `lib/features/smart_summaries/viewmodel/smart_summaries_cubit.dart`
```dart
class SmartSummariesCubit extends Cubit<SmartSummariesState> {
  SmartSummariesCubit()
    : super(const SmartSummariesState(selectedLengthIndex: 0));

  void selectLength(int index) {
    emit(state.copyWith(selectedLengthIndex: index));
  }
}
```

File: `lib/features/smart_summaries/view/pages/smart_summaries_screen.dart`
```dart
SummaryLengthRow(itemList: getSummaryLengths(context)),
...
ElevatedButton(
  onPressed: () {},
  child: Text(context.text.CreateSummary),
),
```

**Implementation Details:**
- State management currently handles summary-length selection cleanly through Cubit.
- Module UI is prepared for next-stage integration with real subject/lecture data and generation endpoint.

### 5.X.7 Quiz Engine (State, Timer, Navigation, Result)

File: `lib/features/quizzes/viewmodel/timer/timer_cubit.dart`
```dart
void startTimer() {
  _timer?.cancel();
  _timer = Timer.periodic(const Duration(seconds: 1), (_) {
    int currentStartTime = state.startTime;
    if (currentStartTime > 0 && _timer?.isActive == true) {
      emit(TimerState(startTime: currentStartTime - 1));
    } else {
      _timer?.cancel();
    }
  });
}
```

File: `lib/features/quizzes/view/pages/quizzes_questions_screen.dart`
```dart
@override
void initState() {
  _timerCubit = context.read<TimerCubit>();
  _timerCubit.startTimer();
  super.initState();
}

@override
void dispose() {
  _controller.dispose();
  _timerCubit.stopTimer();
  super.dispose();
}
```

**Implementation Details:**
- Quiz timer is lifecycle-safe and explicitly stopped on screen disposal.
- Countdown state is shared through Bloc to update UI reactively.

File: `lib/features/quizzes/viewmodel/quiz/quiz_cubit.dart`
```dart
void selectChoice({required int questionIndex, required String value}) {
  final Map<int, String> next = Map<int, String>.from(state.selectedChoices);
  next[questionIndex] = value;
  emit(state.copyWith(selectedChoices: next));
}

void setEssayAnswer({required int questionIndex, required String value}) {
  final Map<int, String> next = Map<int, String>.from(state.essayAnswers);
  next[questionIndex] = value;
  emit(state.copyWith(essayAnswers: next));
}
```

File: `lib/features/quizzes/view/pages/quizzes_answers_screen.dart`
```dart
AnswerScreenBody(score: 92.5, correctAnswers: 3, aiAssistance: 2),
```

**Implementation Details:**
- Multiple-choice and essay responses are persisted in separate state maps.
- The result screen demonstrates grading output rendering; currently populated with fixed demo values.

### 5.X.8 Fees and Payment Workflow

File: `lib/features/fees/view/pages/fees_screen.dart`
```dart
ElevatedButton(
  onPressed: () {
    RoutesManager.to(context, PaymentScreen.routeName);
  },
  child: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(Icons.payment_rounded, ...),
      Text(context.text.PayUnpaidFees),
    ],
  ),
),
```

File: `lib/features/fees/view/pages/payment_screen.dart`
```dart
if (state is PaymentFeesSelect) {
  return PaymentFeesSelectBody(
    onPressed: () {
      if (context.read<PaymentCubit>().selectedFees.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.text.SelectAtLeastOneFee)),
        );
      } else {
        context.read<PaymentCubit>().screenChangerForward();
      }
    },
  );
}
```

File: `lib/features/fees/viewmodel/payment/payment_cubit.dart`
```dart
void screenChangerForward() {
  if (state is PaymentFeesSelect) {
    emit(PaymentMethodSelect(
      totalFees: totalFees,
      selectedPaymentMethod: selectedPaymentMethod,
    ));
  } else if (state is PaymentMethodSelect) {
    emit(PaymentFawrySelected(code: _generate6DigitCode()));
  }
}
```

**Implementation Details:**
- Payment is modeled as a three-step state machine: fee selection → method selection → generated code.
- Selection validation is performed before state progression.
- A generated code flow is implemented for Fawry payment branch simulation.

### 5.X.9 Academic Results Module

File: `lib/features/academic_results/view/pages/academic_results_screen.dart`
```dart
if (state is AcademicResultInitial) {
  return ResultTypeStateBody(viewmodel: viewmodel);
} else if (state is AcademicResultFinal) {
  return AcademicResultFinalBody();
} else if (state is AcademicResultPracticalOral) {
  return Center(child: Text('Practical and Oral Results'));
} else if (state is AcademicResultElectronicExams) {
  return Center(child: Text('Electronic Exams Results'));
}
```

File: `lib/features/academic_results/viewmodel/academic_result_cubit.dart`
```dart
void getAcademicResultsFinal() {
  emit(AcademicResultFinal());
}
```

**Implementation Details:**
- Results module supports multiple academic result views via explicit Cubit states.
- State transitions are straightforward and extensible for real data binding.

### 5.X.10 Academic Achievements Module

File: `lib/features/academic_achievements/view/pages/academic_achievements_screen.dart`
```dart
final viewmodel = AcademicAchievementsViewmodel.getAcademicAchievements(context);
...
children: List.generate(
  viewmodel.length,
  (index) => AAContainer(item: viewmodel[index]),
),
```

**Implementation Details:**
- Achievements are rendered from viewmodel-provided entries using reusable card widgets.
- Screen structure is data-driven and translation-aware.

### 5.X.11 Profile Module and Logout Event Flow

File: `lib/features/profile/viewmodel/profile_cubit.dart`
```dart
void switchPage(int index) {
  emit(state.copyWith(activePage: index));
}

void confirmLogout() {
  emit(state.copyWith(navigateToLogin: true));
}
```

File: `lib/features/profile/view/pages/profile_screen.dart`
```dart
if (state.navigateToLogin) {
  context.read<ProfileCubit>().consumeLogoutNavigation();
  RoutesManager.toReplace(context, LoginScreen.routeName);
}
```

**Implementation Details:**
- Profile feature uses a selector-based page swap (personal info / change password).
- Logout is emitted as navigation event state and consumed by listener.

### 5.X.12 Data Access and Persistence Layer

File: `lib/core/services/api_service.dart`
```dart
class ApiService {
  final Dio apiClient = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

  Future<UserDataModel> loginService(String email, String password) async {
    final response = await apiClient.post(
      '/login',
      data: {'email': email, 'password': password},
    );
    if (response.statusCode == 200) {
      return UserDataModel.fromJson(response.data);
    } else {
      throw Exception('Failed to login');
    }
  }
}
```

File: `lib/core/utils/app_shared_preferences.dart`
```dart
Future<void> setData(String key, dynamic value) async {
  if (value is String) {
    await _prefs.setString(key, value);
  } else if (value is int) {
    await _prefs.setInt(key, value);
  } else if (value is double) {
    await _prefs.setDouble(key, value);
  } else if (value is bool) {
    await _prefs.setBool(key, value);
  } else if (value is List<String>) {
    await _prefs.setStringList(key, value);
  } else {
    throw Exception("Unsupported data type");
  }
}
```

**Implementation Details:**
- `ApiService` abstracts remote communication through Dio-based methods.
- `AppPreferences` provides typed local persistence helpers for primitive and model data.

### 5.X.13 Localization Resources

File: `lib/l10n/intl_en.arb`
```json
{
  "StudentServicesPortal": "Student Services Portal",
  "AIAssistant": "AI Assistant",
  "SmartSummaries": "Smart Summaries",
  "Quizzes": "Quizzes"
}
```

File: `lib/l10n/intl_ar.arb`
```json
{
  "StudentServicesPortal": "بوابة الخدمات الطلابية",
  "AIAssistant": "المساعد الذكي",
  "SmartSummaries": "الملخصات الذكية",
  "Quizzes": "الاختبارات"
}
```

**Implementation Details:**
- The app provides bilingual localization packs with equivalent semantic keys.
- UI text is consumed through generated extension accessors (`context.text.*`).

---

## Project Structure Snapshot

```text
lib/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── extensions/
│   ├── models/
│   ├── routing/
│   ├── services/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── features/
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   ├── home/
│   ├── ai_assistant/
│   ├── smart_summaries/
│   ├── quizzes/
│   ├── fees/
│   ├── academic_results/
│   ├── academic_achievements/
│   ├── profile/
│   └── forgot_password/
├── l10n/
├── generated/
└── main.dart
```

---

## Run and Build Instructions

```bash
flutter pub get
flutter run
```

Optional production builds:

```bash
flutter build apk
flutter build appbundle
```

---

## Pandoc Conversion Example

```bash
pandoc README.md -o EduHub_Flutter_Section.docx
```

