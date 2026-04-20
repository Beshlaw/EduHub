import 'package:edu_hub/features/home/model/ai_services_model.dart';
import 'package:edu_hub/features/onboarding/model/onboarding_page_model.dart';
import 'package:edu_hub/features/home/model/student_services_model.dart';
import 'package:edu_hub/features/academic_achievements/view/pages/academic_achievements_screen.dart';
import 'package:edu_hub/features/ai_assistant/view/pages/ai_assistant_screen.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_screen.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/constants/images_provider.dart';
import 'package:edu_hub/core/routing/routes_manger.dart';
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
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.UniversityMail,
    icon: CupertinoIcons.mail,
    color: kUniversityMailColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.Fees,
    icon: CupertinoIcons.money_dollar_circle,
    color: kFeesColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.MilitaryEducation,
    icon: CupertinoIcons.shield,
    color: kMilitaryEducationColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.Specialization,
    icon: CupertinoIcons.bookmark,
    color: kSpecializationColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.ElectiveCourses,
    icon: CupertinoIcons.book,
    color: kElectiveCoursesColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.MyCourses,
    icon: CupertinoIcons.book_circle,
    color: kMyCoursesColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.Schedules,
    icon: CupertinoIcons.calendar,
    color: kSchedulesColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.StudentHospital,
    icon: CupertinoIcons.heart,
    color: kStudentHospitalColor,
    onTap: () {},
  ),
  StudentServicesModel(
    title: context.text.Services,
    icon: CupertinoIcons.gear,
    color: kServicesColor,
    onTap: () {},
  ),
  // StudentServices(
  //   title: context.text.PersonalData,
  //   icon: CupertinoIcons.person_crop_circle,
  //   color: kPersonalDataColor,
  // ),
  // StudentServices(
  //   title: context.text.VaccineData,
  //   icon: CupertinoIcons.heart,
  //   color: kVaccineDataColor,
  // ),
  // StudentServices(
  //   title: context.text.IDCards,
  //   icon: CupertinoIcons.creditcard,
  //   color: kIDCardsColor,
  // ),
  // StudentServices(
  //   title: context.text.Questionnaire,
  //   icon: CupertinoIcons.question_circle,
  //   color: kQuestionnaireColor,
  // ),
];

List<OnboardingPageModel> getOnboardingPages(BuildContext context) {
  return [
    OnboardingPageModel(
      img: KImagesProvider.kOnboarding1,
      title: context.text.UNIVERSITYPORTAL,
      sectTtle1: context.text.Welcometo,
      sectTtle2: context.text.EduHub,
      subTitle: context.text.Yoursmartacademic,
    ),
    OnboardingPageModel(
      img: KImagesProvider.kOnboarding2,
      title: context.text.ANALYTICS,
      sectTtle1: context.text.TrackYour,
      sectTtle2: context.text.Progress,
      subTitle: context.text.Easilyviewyourgrades,
    ),
    OnboardingPageModel(
      img: KImagesProvider.kOnboarding3,
      title: context.text.AIPOWERED,
      sectTtle1: context.text.AILearning,
      sectTtle2: context.text.Assistant,
      subTitle: context.text.UseAItoolstohelp,
    ),
  ];
}

List<AiServicesModel> getAiServicesList(BuildContext context) => [
  AiServicesModel(
    onTap: () {
      RoutesManger.to(context, AiAssistantScreen.routeName);
    },
    title: context.text.AIAssistant,
    icon: CupertinoIcons.sparkles,
  ),
  AiServicesModel(
    onTap: () {
      RoutesManger.to(context, QuizzesScreen.routeName);
    },
    title: context.text.Quizzes,
    icon: CupertinoIcons.doc_append,
  ),
  AiServicesModel(
    onTap: () {
      RoutesManger.to(context, SmartSummariesScreen.routeName);
    },

    title: context.text.SmartSummaries,
    icon: CupertinoIcons.book,
  ),
  AiServicesModel(
    onTap: () {
      RoutesManger.to(context, AcademicAchievementsScreen.routeName);
    },
    title: context.text.AcademicAchievements,
    icon: CupertinoIcons.star,
  ),
];

List<String> getSummaryLenths(BuildContext context) => [
  context.text.Short,
  context.text.Medium,
  context.text.Long,
];
