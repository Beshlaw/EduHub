import 'package:edu_hub/features/academic_results/view/pages/academic_results_screen.dart';
import 'package:edu_hub/features/fees/view/pages/fees_screen.dart';
import 'package:edu_hub/features/home/model/ai_services_model.dart';
import 'package:edu_hub/features/onboarding/model/onboarding_page_model.dart';
import 'package:edu_hub/features/home/model/student_services_model.dart';
import 'package:edu_hub/features/academic_achievements/view/pages/academic_achievements_screen.dart';
import 'package:edu_hub/features/ai_assistant/view/pages/ai_assistant_screen.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_screen.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_guardian_form.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_password_form.dart';
import 'package:edu_hub/features/auth/view/widgets/signup_personal_form.dart';
import 'package:edu_hub/features/smart_summaries/view/pages/smart_summaries_screen.dart';
import 'package:flutter/cupertino.dart';

String kLocale = kEngLocale;
String kEngLocale = 'en';
String kArabicLocale = 'ar';
List<Widget> signupPages = [
  SignupPersonalForm(),
  SignupGuardianForm(),
  SignupPasswordForm(),
];
List<StudentServicesModel> getStudentServicesList(BuildContext context) => [
  StudentServicesModel(
    title: context.text.AcademicResults,
    icon: CupertinoIcons.doc_text,
    color: kAcademicResultsColor,
    route: AcademicresultsScreen.routeName,
  ),
  StudentServicesModel(
    title: context.text.UniversityMail,
    icon: CupertinoIcons.mail,
    color: kUniversityMailColor,
    route: '',
  ),
  StudentServicesModel(
    title: context.text.Fees,
    icon: CupertinoIcons.money_dollar_circle,
    color: kFeesColor,
    route: FeesScreen.routeName,
  ),
  StudentServicesModel(
    title: context.text.MilitaryEducation,
    icon: CupertinoIcons.shield,
    color: kMilitaryEducationColor,
    route: '',
  ),
  StudentServicesModel(
    title: context.text.Specialization,
    icon: CupertinoIcons.bookmark,
    color: kSpecializationColor,
    route: '',
  ),
  StudentServicesModel(
    title: context.text.ElectiveCourses,
    icon: CupertinoIcons.book,
    color: kElectiveCoursesColor,
    route: '',
  ),
  StudentServicesModel(
    title: context.text.MyCourses,
    icon: CupertinoIcons.book_circle,
    color: kMyCoursesColor,
    route: '',
  ),
  StudentServicesModel(
    title: context.text.Schedules,
    icon: CupertinoIcons.calendar,
    color: kSchedulesColor,
    route: '',
  ),
  StudentServicesModel(
    title: context.text.StudentHospital,
    icon: CupertinoIcons.heart,
    color: kStudentHospitalColor,
    route: '',
  ),
  StudentServicesModel(
    title: context.text.Services,
    icon: CupertinoIcons.gear,
    color: kServicesColor,
    route: '',
  ),
];

List<OnboardingPageModel> getOnboardingPages(BuildContext context) {
  return [
    OnboardingPageModel(
      img: KImagesProvider.kOnboarding1,
      title: context.text.UNIVERSITYPORTAL,
      sectionTitle1: context.text.Welcometo,
      sectionTitle2: context.text.EduHub,
      subTitle: context.text.Yoursmartacademic,
    ),
    OnboardingPageModel(
      img: KImagesProvider.kOnboarding2,
      title: context.text.ANALYTICS,
      sectionTitle1: context.text.TrackYour,
      sectionTitle2: context.text.Progress,
      subTitle: context.text.Easilyviewyourgrades,
    ),
    OnboardingPageModel(
      img: KImagesProvider.kOnboarding3,
      title: context.text.AIPOWERED,
      sectionTitle1: context.text.AILearning,
      sectionTitle2: context.text.Assistant,
      subTitle: context.text.UseAItoolstohelp,
    ),
  ];
}

List<AiServicesModel> getAiServicesList(BuildContext context) => [
  // OLD UI LOGIC (commented as requested):
  // AiServicesModel(
  //   onTap: () {
  //     RoutesManager.to(context, AiAssistantScreen.routeName);
  //   },
  //   title: context.text.AIAssistant,
  //   icon: CupertinoIcons.sparkles,
  // ),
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
  AiServicesModel(
    title: context.text.AcademicAchievements,
    icon: CupertinoIcons.star,
    routeName: AcademicAchievementsScreen.routeName,
  ),
];

List<String> getSummaryLengths(BuildContext context) => [
  context.text.Short,
  context.text.Medium,
  context.text.Long,
];

String kCapitalize(String text) {
  if (text.isEmpty) return text;

  return text[0].toUpperCase() + text.substring(1);
}
