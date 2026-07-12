// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Student Services Portal`
  String get StudentServicesPortal {
    return Intl.message(
      'Student Services Portal',
      name: 'StudentServicesPortal',
      desc: '',
      args: [],
    );
  }

  /// `Mansoura University`
  String get MansouraUniversity {
    return Intl.message(
      'Mansoura University',
      name: 'MansouraUniversity',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get Login {
    return Intl.message('Login', name: 'Login', desc: '', args: []);
  }

  /// `Username`
  String get Username {
    return Intl.message('Username', name: 'Username', desc: '', args: []);
  }

  /// `Password`
  String get Password {
    return Intl.message('Password', name: 'Password', desc: '', args: []);
  }

  /// `Remember me?`
  String get Rememberme {
    return Intl.message('Remember me?', name: 'Rememberme', desc: '', args: []);
  }

  /// `Forgot password?`
  String get Forgotpasswordq {
    return Intl.message(
      'Forgot password?',
      name: 'Forgotpasswordq',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get Donthaveanaccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'Donthaveanaccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign up`
  String get Signup {
    return Intl.message('Sign up', name: 'Signup', desc: '', args: []);
  }

  /// `Enter username`
  String get Enterusername {
    return Intl.message(
      'Enter username',
      name: 'Enterusername',
      desc: '',
      args: [],
    );
  }

  /// `Enter password`
  String get Enterpassword {
    return Intl.message(
      'Enter password',
      name: 'Enterpassword',
      desc: '',
      args: [],
    );
  }

  /// `Create New Account`
  String get CreateNewAccount {
    return Intl.message(
      'Create New Account',
      name: 'CreateNewAccount',
      desc: '',
      args: [],
    );
  }

  /// `Fill in the details below to create your account`
  String get Fillinthedetailsbelowtocreateyouraccount {
    return Intl.message(
      'Fill in the details below to create your account',
      name: 'Fillinthedetailsbelowtocreateyouraccount',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get FullName {
    return Intl.message('Full Name', name: 'FullName', desc: '', args: []);
  }

  /// `Email`
  String get Email {
    return Intl.message('Email', name: 'Email', desc: '', args: []);
  }

  /// `Confirm Password`
  String get ConfirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'ConfirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get Alreadyhaveanaccount {
    return Intl.message(
      'Already have an account?',
      name: 'Alreadyhaveanaccount',
      desc: '',
      args: [],
    );
  }

  /// `Login Now`
  String get LoginNow {
    return Intl.message('Login Now', name: 'LoginNow', desc: '', args: []);
  }

  /// `Create Account`
  String get CreateAccount {
    return Intl.message(
      'Create Account',
      name: 'CreateAccount',
      desc: '',
      args: [],
    );
  }

  /// `Enter your full name`
  String get Enteryourfullname {
    return Intl.message(
      'Enter your full name',
      name: 'Enteryourfullname',
      desc: '',
      args: [],
    );
  }

  /// `Enter national ID`
  String get EnternationalID {
    return Intl.message(
      'Enter national ID',
      name: 'EnternationalID',
      desc: '',
      args: [],
    );
  }

  /// `National ID`
  String get NationalID {
    return Intl.message('National ID', name: 'NationalID', desc: '', args: []);
  }

  /// `Enter your email`
  String get Enteryouremail {
    return Intl.message(
      'Enter your email',
      name: 'Enteryouremail',
      desc: '',
      args: [],
    );
  }

  /// `Confirm your password`
  String get Confirmyourpassword {
    return Intl.message(
      'Confirm your password',
      name: 'Confirmyourpassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get Enteryourphonenumber {
    return Intl.message(
      'Enter your phone number',
      name: 'Enteryourphonenumber',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get PhoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'PhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter password`
  String get Reenterpassword {
    return Intl.message(
      'Re-enter password',
      name: 'Reenterpassword',
      desc: '',
      args: [],
    );
  }

  // skipped getter for the 'Alreadyhaveanaccount?' key

  /// `Forgot Password`
  String get ForgotPassword {
    return Intl.message(
      'Forgot Password',
      name: 'ForgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your details to reset your password`
  String get Enteryourdetailstoresetyourpassword {
    return Intl.message(
      'Enter your details to reset your password',
      name: 'Enteryourdetailstoresetyourpassword',
      desc: '',
      args: [],
    );
  }

  /// `Back to Login`
  String get BacktoLogin {
    return Intl.message(
      'Back to Login',
      name: 'BacktoLogin',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get ResetPassword {
    return Intl.message(
      'Reset Password',
      name: 'ResetPassword',
      desc: '',
      args: [],
    );
  }

  /// `A password reset link will be sent to your email`
  String get Apasswordresetlinkwillbesenttoyouremail {
    return Intl.message(
      'A password reset link will be sent to your email',
      name: 'Apasswordresetlinkwillbesenttoyouremail',
      desc: '',
      args: [],
    );
  }

  /// `Send Reset Link`
  String get SendResetLink {
    return Intl.message(
      'Send Reset Link',
      name: 'SendResetLink',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Student Portal`
  String get WelcometoStudentPortal {
    return Intl.message(
      'Welcome to Student Portal',
      name: 'WelcometoStudentPortal',
      desc: '',
      args: [],
    );
  }

  /// `Choose from the services below to access your academic information and manage your account`
  String get Choosefromtheservices {
    return Intl.message(
      'Choose from the services below to access your academic information and manage your account',
      name: 'Choosefromtheservices',
      desc: '',
      args: [],
    );
  }

  /// `AI Tools`
  String get AITools {
    return Intl.message('AI Tools', name: 'AITools', desc: '', args: []);
  }

  /// `Academic Achievements`
  String get AcademicAchievements {
    return Intl.message(
      'Academic Achievements',
      name: 'AcademicAchievements',
      desc: '',
      args: [],
    );
  }

  /// `Smart Summaries`
  String get SmartSummaries {
    return Intl.message(
      'Smart Summaries',
      name: 'SmartSummaries',
      desc: '',
      args: [],
    );
  }

  /// `Article Correction`
  String get ArticleCorrection {
    return Intl.message(
      'Article Correction',
      name: 'ArticleCorrection',
      desc: '',
      args: [],
    );
  }

  /// `AI Assistant`
  String get AIAssistant {
    return Intl.message(
      'AI Assistant',
      name: 'AIAssistant',
      desc: '',
      args: [],
    );
  }

  /// `Student Services`
  String get StudentServices {
    return Intl.message(
      'Student Services',
      name: 'StudentServices',
      desc: '',
      args: [],
    );
  }

  /// `Personal Data`
  String get PersonalData {
    return Intl.message(
      'Personal Data',
      name: 'PersonalData',
      desc: '',
      args: [],
    );
  }

  /// `Academic Results`
  String get AcademicResults {
    return Intl.message(
      'Academic Results',
      name: 'AcademicResults',
      desc: '',
      args: [],
    );
  }

  /// `Vaccine Data`
  String get VaccineData {
    return Intl.message(
      'Vaccine Data',
      name: 'VaccineData',
      desc: '',
      args: [],
    );
  }

  /// `University Mail`
  String get UniversityMail {
    return Intl.message(
      'University Mail',
      name: 'UniversityMail',
      desc: '',
      args: [],
    );
  }

  /// `Fees`
  String get Fees {
    return Intl.message('Fees', name: 'Fees', desc: '', args: []);
  }

  /// `Military Education`
  String get MilitaryEducation {
    return Intl.message(
      'Military Education',
      name: 'MilitaryEducation',
      desc: '',
      args: [],
    );
  }

  /// `ID Cards`
  String get IDCards {
    return Intl.message('ID Cards', name: 'IDCards', desc: '', args: []);
  }

  /// `Questionnaire`
  String get Questionnaire {
    return Intl.message(
      'Questionnaire',
      name: 'Questionnaire',
      desc: '',
      args: [],
    );
  }

  /// `Specialization`
  String get Specialization {
    return Intl.message(
      'Specialization',
      name: 'Specialization',
      desc: '',
      args: [],
    );
  }

  /// `Elective Courses`
  String get ElectiveCourses {
    return Intl.message(
      'Elective Courses',
      name: 'ElectiveCourses',
      desc: '',
      args: [],
    );
  }

  /// `My Courses`
  String get MyCourses {
    return Intl.message('My Courses', name: 'MyCourses', desc: '', args: []);
  }

  /// `Schedules`
  String get Schedules {
    return Intl.message('Schedules', name: 'Schedules', desc: '', args: []);
  }

  /// `Student Hospital`
  String get StudentHospital {
    return Intl.message(
      'Student Hospital',
      name: 'StudentHospital',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get Services {
    return Intl.message('Services', name: 'Services', desc: '', args: []);
  }

  /// `Profile Picture`
  String get ProfilePicture {
    return Intl.message(
      'Profile Picture',
      name: 'ProfilePicture',
      desc: '',
      args: [],
    );
  }

  /// `Student ID`
  String get StudentID {
    return Intl.message('Student ID', name: 'StudentID', desc: '', args: []);
  }

  /// `Save Changes`
  String get SaveChanges {
    return Intl.message(
      'Save Changes',
      name: 'SaveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Level`
  String get Level {
    return Intl.message('Level', name: 'Level', desc: '', args: []);
  }

  /// `Department`
  String get Department {
    return Intl.message('Department', name: 'Department', desc: '', args: []);
  }

  /// `Faculty`
  String get Faculty {
    return Intl.message('Faculty', name: 'Faculty', desc: '', args: []);
  }

  /// `Name in English`
  String get NameinEnglish {
    return Intl.message(
      'Name in English',
      name: 'NameinEnglish',
      desc: '',
      args: [],
    );
  }

  /// `Name in Arabic`
  String get NameinArabic {
    return Intl.message(
      'Name in Arabic',
      name: 'NameinArabic',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get PersonalInformation {
    return Intl.message(
      'Personal Information',
      name: 'PersonalInformation',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get ChangePassword {
    return Intl.message(
      'Change Password',
      name: 'ChangePassword',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get CurrentPassword {
    return Intl.message(
      'Current Password',
      name: 'CurrentPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get NewPassword {
    return Intl.message(
      'New Password',
      name: 'NewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get ConfirmNewPassword {
    return Intl.message(
      'Confirm New Password',
      name: 'ConfirmNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter current password`
  String get Entercurrentpassword {
    return Intl.message(
      'Enter current password',
      name: 'Entercurrentpassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter new password`
  String get Enternewpassword {
    return Intl.message(
      'Enter new password',
      name: 'Enternewpassword',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter your new password`
  String get Reenteryournewpassword {
    return Intl.message(
      'Re-enter your new password',
      name: 'Reenteryournewpassword',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get Profile {
    return Intl.message('Profile', name: 'Profile', desc: '', args: []);
  }

  /// `UNIVERSITY PORTAL`
  String get UNIVERSITYPORTAL {
    return Intl.message(
      'UNIVERSITY PORTAL',
      name: 'UNIVERSITYPORTAL',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to`
  String get Welcometo {
    return Intl.message('Welcome to', name: 'Welcometo', desc: '', args: []);
  }

  /// `EduHub`
  String get EduHub {
    return Intl.message('EduHub', name: 'EduHub', desc: '', args: []);
  }

  /// `Your smart academic hub for managing your university life. Access everything you need in one place.`
  String get Yoursmartacademic {
    return Intl.message(
      'Your smart academic hub for managing your university life. Access everything you need in one place.',
      name: 'Yoursmartacademic',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get GetStarted {
    return Intl.message('Get Started', name: 'GetStarted', desc: '', args: []);
  }

  /// `Continue`
  String get Continue {
    return Intl.message('Continue', name: 'Continue', desc: '', args: []);
  }

  /// `Easily view your grades, courses, schedules, and exam results in one organized place.`
  String get Easilyviewyourgrades {
    return Intl.message(
      'Easily view your grades, courses, schedules, and exam results in one organized place.',
      name: 'Easilyviewyourgrades',
      desc: '',
      args: [],
    );
  }

  /// `Progress`
  String get Progress {
    return Intl.message('Progress', name: 'Progress', desc: '', args: []);
  }

  /// `Track Your`
  String get TrackYour {
    return Intl.message('Track Your', name: 'TrackYour', desc: '', args: []);
  }

  /// `ANALYTICS`
  String get ANALYTICS {
    return Intl.message('ANALYTICS', name: 'ANALYTICS', desc: '', args: []);
  }

  /// `Use AI tools to help you study, summarize lessons, and answer your academic questions instantly.`
  String get UseAItoolstohelp {
    return Intl.message(
      'Use AI tools to help you study, summarize lessons, and answer your academic questions instantly.',
      name: 'UseAItoolstohelp',
      desc: '',
      args: [],
    );
  }

  /// `Assistant`
  String get Assistant {
    return Intl.message('Assistant', name: 'Assistant', desc: '', args: []);
  }

  /// `AI Learning`
  String get AILearning {
    return Intl.message('AI Learning', name: 'AILearning', desc: '', args: []);
  }

  /// `AI POWERED`
  String get AIPOWERED {
    return Intl.message('AI POWERED', name: 'AIPOWERED', desc: '', args: []);
  }

  /// `Skip`
  String get Skip {
    return Intl.message('Skip', name: 'Skip', desc: '', args: []);
  }

  /// `Password Settings`
  String get PasswordSettings {
    return Intl.message(
      'Password Settings',
      name: 'PasswordSettings',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get Country {
    return Intl.message('Country', name: 'Country', desc: '', args: []);
  }

  /// `City`
  String get City {
    return Intl.message('City', name: 'City', desc: '', args: []);
  }

  /// `Government`
  String get Government {
    return Intl.message('Government', name: 'Government', desc: '', args: []);
  }

  /// `Religion`
  String get Religion {
    return Intl.message('Religion', name: 'Religion', desc: '', args: []);
  }

  /// `Nationality`
  String get Nationality {
    return Intl.message('Nationality', name: 'Nationality', desc: '', args: []);
  }

  /// `Log Out`
  String get LogOut {
    return Intl.message('Log Out', name: 'LogOut', desc: '', args: []);
  }

  /// `Are you sure you want to log out?`
  String get Areyousureyouwanttologout {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'Areyousureyouwanttologout',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get Cancel {
    return Intl.message('Cancel', name: 'Cancel', desc: '', args: []);
  }

  /// `Guardian Information`
  String get GuardianInformation {
    return Intl.message(
      'Guardian Information',
      name: 'GuardianInformation',
      desc: '',
      args: [],
    );
  }

  /// `Create Password`
  String get CreatePassword {
    return Intl.message(
      'Create Password',
      name: 'CreatePassword',
      desc: '',
      args: [],
    );
  }

  /// `Next Step`
  String get NextStep {
    return Intl.message('Next Step', name: 'NextStep', desc: '', args: []);
  }

  /// `Mansoura`
  String get Mansoura {
    return Intl.message('Mansoura', name: 'Mansoura', desc: '', args: []);
  }

  /// `Muslim`
  String get Muslim {
    return Intl.message('Muslim', name: 'Muslim', desc: '', args: []);
  }

  /// `Egypt`
  String get Egypt {
    return Intl.message('Egypt', name: 'Egypt', desc: '', args: []);
  }

  /// `Work Place`
  String get WorkPlace {
    return Intl.message('Work Place', name: 'WorkPlace', desc: '', args: []);
  }

  /// `Guardian Name`
  String get GuardianName {
    return Intl.message(
      'Guardian Name',
      name: 'GuardianName',
      desc: '',
      args: [],
    );
  }

  /// `Guardian Phone`
  String get GuardianPhone {
    return Intl.message(
      'Guardian Phone',
      name: 'GuardianPhone',
      desc: '',
      args: [],
    );
  }

  /// `Job`
  String get Job {
    return Intl.message('Job', name: 'Job', desc: '', args: []);
  }

  /// `Enter guardian name`
  String get Enterguardianname {
    return Intl.message(
      'Enter guardian name',
      name: 'Enterguardianname',
      desc: '',
      args: [],
    );
  }

  /// `Enter guardian phone`
  String get Enterguardianphone {
    return Intl.message(
      'Enter guardian phone',
      name: 'Enterguardianphone',
      desc: '',
      args: [],
    );
  }

  /// `Enter guardian Job`
  String get Enterguardianjob {
    return Intl.message(
      'Enter guardian Job',
      name: 'Enterguardianjob',
      desc: '',
      args: [],
    );
  }

  /// `Dakahlia`
  String get Dakahlia {
    return Intl.message('Dakahlia', name: 'Dakahlia', desc: '', args: []);
  }

  /// `Verify the Code`
  String get verifytheCode {
    return Intl.message(
      'Verify the Code',
      name: 'verifytheCode',
      desc: '',
      args: [],
    );
  }

  /// `The 4 Digit Code sent to your email`
  String get The4DigitCodesenttoyouremail {
    return Intl.message(
      'The 4 Digit Code sent to your email',
      name: 'The4DigitCodesenttoyouremail',
      desc: '',
      args: [],
    );
  }

  /// `Send Code`
  String get SendCode {
    return Intl.message('Send Code', name: 'SendCode', desc: '', args: []);
  }

  /// `Resend Code`
  String get ResendCode {
    return Intl.message('Resend Code', name: 'ResendCode', desc: '', args: []);
  }

  /// `Verify`
  String get Verify {
    return Intl.message('Verify', name: 'Verify', desc: '', args: []);
  }

  /// `Save`
  String get Save {
    return Intl.message('Save', name: 'Save', desc: '', args: []);
  }

  /// `Your New Password has been Saved Successfully`
  String get YourNewPasswordhasbeenSavedSuccessfuly {
    return Intl.message(
      'Your New Password has been Saved Successfully',
      name: 'YourNewPasswordhasbeenSavedSuccessfuly',
      desc: '',
      args: [],
    );
  }

  /// `Password Saved`
  String get PasswordSaved {
    return Intl.message(
      'Password Saved',
      name: 'PasswordSaved',
      desc: '',
      args: [],
    );
  }

  /// `Nova AI`
  String get NovaAI {
    return Intl.message('Nova AI', name: 'NovaAI', desc: '', args: []);
  }

  /// `Hi! I'm Nova👋 your EduHub assistant. How can I help you today?`
  String get HiImNovayourEduHubassistantHowcanIhelpyoutoday {
    return Intl.message(
      'Hi! I\'m Nova👋 your EduHub assistant. How can I help you today?',
      name: 'HiImNovayourEduHubassistantHowcanIhelpyoutoday',
      desc: '',
      args: [],
    );
  }

  /// `Type your question here...`
  String get Typeyourquestionhere {
    return Intl.message(
      'Type your question here...',
      name: 'Typeyourquestionhere',
      desc: '',
      args: [],
    );
  }

  /// `Quizzes`
  String get Quizzes {
    return Intl.message('Quizzes', name: 'Quizzes', desc: '', args: []);
  }

  /// `Choose Subject`
  String get ChooseSubject {
    return Intl.message(
      'Choose Subject',
      name: 'ChooseSubject',
      desc: '',
      args: [],
    );
  }

  /// `Choose Lecture to Summarize`
  String get ChooseLecturetoSummarize {
    return Intl.message(
      'Choose Lecture to Summarize',
      name: 'ChooseLecturetoSummarize',
      desc: '',
      args: [],
    );
  }

  /// `Summary Length:`
  String get SummaryLength {
    return Intl.message(
      'Summary Length:',
      name: 'SummaryLength',
      desc: '',
      args: [],
    );
  }

  /// `Short`
  String get Short {
    return Intl.message('Short', name: 'Short', desc: '', args: []);
  }

  /// `Medium`
  String get Medium {
    return Intl.message('Medium', name: 'Medium', desc: '', args: []);
  }

  /// `Long`
  String get Long {
    return Intl.message('Long', name: 'Long', desc: '', args: []);
  }

  /// `Create Summary`
  String get CreateSummary {
    return Intl.message(
      'Create Summary',
      name: 'CreateSummary',
      desc: '',
      args: [],
    );
  }

  /// `Artificial Intelligence Quiz`
  String get ArtificialIntelligenceQuiz {
    return Intl.message(
      'Artificial Intelligence Quiz',
      name: 'ArtificialIntelligenceQuiz',
      desc: '',
      args: [],
    );
  }

  /// `Computer Science`
  String get ComputerScience {
    return Intl.message(
      'Computer Science',
      name: 'ComputerScience',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to the Smart Quiz`
  String get WelcometotheSmartQuiz {
    return Intl.message(
      'Welcome to the Smart Quiz',
      name: 'WelcometotheSmartQuiz',
      desc: '',
      args: [],
    );
  }

  /// `Complete the quiz within the time limit and submit your answers`
  String get Completethequizwithinthe {
    return Intl.message(
      'Complete the quiz within the time limit and submit your answers',
      name: 'Completethequizwithinthe',
      desc: '',
      args: [],
    );
  }

  /// `Duration`
  String get Duration {
    return Intl.message('Duration', name: 'Duration', desc: '', args: []);
  }

  /// `Total Questions`
  String get TotalQuestions {
    return Intl.message(
      'Total Questions',
      name: 'TotalQuestions',
      desc: '',
      args: [],
    );
  }

  /// `Auto Grading`
  String get AutoGrading {
    return Intl.message(
      'Auto Grading',
      name: 'AutoGrading',
      desc: '',
      args: [],
    );
  }

  /// `Total Points`
  String get TotalPoints {
    return Intl.message(
      'Total Points',
      name: 'TotalPoints',
      desc: '',
      args: [],
    );
  }

  /// `Quiz Instructions`
  String get QuizInstructions {
    return Intl.message(
      'Quiz Instructions',
      name: 'QuizInstructions',
      desc: '',
      args: [],
    );
  }

  /// `Contains 3 multiple choice and 2 essay questions`
  String get Containsmultiplechoiceandessayquestions {
    return Intl.message(
      'Contains 3 multiple choice and 2 essay questions',
      name: 'Containsmultiplechoiceandessayquestions',
      desc: '',
      args: [],
    );
  }

  /// `Time limit is 30 minutes`
  String get Timelimitis30minutes {
    return Intl.message(
      'Time limit is 30 minutes',
      name: 'Timelimitis30minutes',
      desc: '',
      args: [],
    );
  }

  /// `Essay answers are automatically evaluated`
  String get Essayanswersareautomaticallyevaluated {
    return Intl.message(
      'Essay answers are automatically evaluated',
      name: 'Essayanswersareautomaticallyevaluated',
      desc: '',
      args: [],
    );
  }

  // skipped getter for the 'Answer all questions before submitting' key

  /// `Start Quiz`
  String get StartQuiz {
    return Intl.message('Start Quiz', name: 'StartQuiz', desc: '', args: []);
  }

  /// `You cannot pause the quiz once it starts.`
  String get Youcannotpausethequizonceitstarts {
    return Intl.message(
      'You cannot pause the quiz once it starts.',
      name: 'Youcannotpausethequizonceitstarts',
      desc: '',
      args: [],
    );
  }

  /// `Multiple Choice`
  String get MultipleChoice {
    return Intl.message(
      'Multiple Choice',
      name: 'MultipleChoice',
      desc: '',
      args: [],
    );
  }

  /// `points`
  String get points {
    return Intl.message('points', name: 'points', desc: '', args: []);
  }

  /// `Tip: Your answer will be automatically graded by AI`
  String get TipYouranswerwillbeautomaticallygradedbyAI {
    return Intl.message(
      'Tip: Your answer will be automatically graded by AI',
      name: 'TipYouranswerwillbeautomaticallygradedbyAI',
      desc: '',
      args: [],
    );
  }

  /// `Write your answer here... Be as detailed as possible to get a higher score`
  String get WriteyouranswerhereBeasdetailedaspossible {
    return Intl.message(
      'Write your answer here... Be as detailed as possible to get a higher score',
      name: 'WriteyouranswerhereBeasdetailedaspossible',
      desc: '',
      args: [],
    );
  }

  /// `Question Navigation`
  String get QuestionNavigation {
    return Intl.message(
      'Question Navigation',
      name: 'QuestionNavigation',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get Next {
    return Intl.message('Next', name: 'Next', desc: '', args: []);
  }

  /// `Previous`
  String get Previous {
    return Intl.message('Previous', name: 'Previous', desc: '', args: []);
  }

  /// `Submit Quiz`
  String get SubmitQuiz {
    return Intl.message('Submit Quiz', name: 'SubmitQuiz', desc: '', args: []);
  }

  /// `Quiz Completed!`
  String get QuizCompleted {
    return Intl.message(
      'Quiz Completed!',
      name: 'QuizCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Your answers have been graded successfully!`
  String get Youranswershavebeengradedsuccessfully {
    return Intl.message(
      'Your answers have been graded successfully!',
      name: 'Youranswershavebeengradedsuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Score`
  String get Score {
    return Intl.message('Score', name: 'Score', desc: '', args: []);
  }

  /// `out of`
  String get OutOf {
    return Intl.message('out of', name: 'OutOf', desc: '', args: []);
  }

  /// `Correct`
  String get Correct {
    return Intl.message('Correct', name: 'Correct', desc: '', args: []);
  }

  /// `AI`
  String get AI {
    return Intl.message('AI', name: 'AI', desc: '', args: []);
  }

  /// `Retake Quiz`
  String get RetakeQuiz {
    return Intl.message('Retake Quiz', name: 'RetakeQuiz', desc: '', args: []);
  }

  /// `Excellent`
  String get Excellent {
    return Intl.message('Excellent', name: 'Excellent', desc: '', args: []);
  }

  /// `Good`
  String get Good {
    return Intl.message('Good', name: 'Good', desc: '', args: []);
  }

  /// `Fair`
  String get Fair {
    return Intl.message('Fair', name: 'Fair', desc: '', args: []);
  }

  /// `Poor`
  String get Poor {
    return Intl.message('Poor', name: 'Poor', desc: '', args: []);
  }

  /// `Back to Home`
  String get BacktoHome {
    return Intl.message('Back to Home', name: 'BacktoHome', desc: '', args: []);
  }

  /// `Total Fees`
  String get TotalFees {
    return Intl.message('Total Fees', name: 'TotalFees', desc: '', args: []);
  }

  /// `Total Paid`
  String get TotalPaid {
    return Intl.message('Total Paid', name: 'TotalPaid', desc: '', args: []);
  }

  /// `Paid`
  String get Paid {
    return Intl.message('Paid', name: 'Paid', desc: '', args: []);
  }

  /// `Remaining`
  String get Remaining {
    return Intl.message('Remaining', name: 'Remaining', desc: '', args: []);
  }

  /// `Not Paid`
  String get NotPaid {
    return Intl.message('Not Paid', name: 'NotPaid', desc: '', args: []);
  }

  /// `Pay Unpaid Fees`
  String get PayUnpaidFees {
    return Intl.message(
      'Pay Unpaid Fees',
      name: 'PayUnpaidFees',
      desc: '',
      args: [],
    );
  }

  /// `Academic Fees`
  String get AcademicFees {
    return Intl.message(
      'Academic Fees',
      name: 'AcademicFees',
      desc: '',
      args: [],
    );
  }

  /// `EGP`
  String get EGP {
    return Intl.message('EGP', name: 'EGP', desc: '', args: []);
  }

  /// `Unpaid`
  String get Unpaid {
    return Intl.message('Unpaid', name: 'Unpaid', desc: '', args: []);
  }

  /// `Date`
  String get Date {
    return Intl.message('Date', name: 'Date', desc: '', args: []);
  }

  /// `Pay`
  String get Pay {
    return Intl.message('Pay', name: 'Pay', desc: '', args: []);
  }

  /// `Pay via any Fawry outlet`
  String get PayviaanyFawryoutlet {
    return Intl.message(
      'Pay via any Fawry outlet',
      name: 'PayviaanyFawryoutlet',
      desc: '',
      args: [],
    );
  }

  /// `Fawry`
  String get Fawry {
    return Intl.message('Fawry', name: 'Fawry', desc: '', args: []);
  }

  /// `Pay Selected Fees`
  String get PaySelectedFees {
    return Intl.message(
      'Pay Selected Fees',
      name: 'PaySelectedFees',
      desc: '',
      args: [],
    );
  }

  /// `Selected Fees:`
  String get SelectedFees {
    return Intl.message(
      'Selected Fees:',
      name: 'SelectedFees',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount:`
  String get TotalAmount {
    return Intl.message(
      'Total Amount:',
      name: 'TotalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Select fees to pay`
  String get Selectfeestopay {
    return Intl.message(
      'Select fees to pay',
      name: 'Selectfeestopay',
      desc: '',
      args: [],
    );
  }

  /// `Regenerate Code`
  String get RegenerateCode {
    return Intl.message(
      'Regenerate Code',
      name: 'RegenerateCode',
      desc: '',
      args: [],
    );
  }

  /// `Select at least one fee to proceed with payment`
  String get SelectAtLeastOneFee {
    return Intl.message(
      'Select at least one fee to proceed with payment',
      name: 'SelectAtLeastOneFee',
      desc: '',
      args: [],
    );
  }

  /// `Academic Results`
  String get AcademeicResults {
    return Intl.message(
      'Academic Results',
      name: 'AcademeicResults',
      desc: '',
      args: [],
    );
  }

  /// `Results`
  String get Results {
    return Intl.message('Results', name: 'Results', desc: '', args: []);
  }

  /// `Choose the type of results you want to view`
  String get Choosethetypeofresultsyouwanttoview {
    return Intl.message(
      'Choose the type of results you want to view',
      name: 'Choosethetypeofresultsyouwanttoview',
      desc: '',
      args: [],
    );
  }

  /// `Practical & Oral`
  String get PracticalOral {
    return Intl.message(
      'Practical & Oral',
      name: 'PracticalOral',
      desc: '',
      args: [],
    );
  }

  /// `View your academic results for all academic years`
  String get Viewyouracademicresultsforallacademicyears {
    return Intl.message(
      'View your academic results for all academic years',
      name: 'Viewyouracademicresultsforallacademicyears',
      desc: '',
      args: [],
    );
  }

  /// `View your practical and oral exam results`
  String get Viewyourpracticalandoralexamresults {
    return Intl.message(
      'View your practical and oral exam results',
      name: 'Viewyourpracticalandoralexamresults',
      desc: '',
      args: [],
    );
  }

  /// `View your electronic exam results`
  String get Viewyourelectronicexamresults {
    return Intl.message(
      'View your electronic exam results',
      name: 'Viewyourelectronicexamresults',
      desc: '',
      args: [],
    );
  }

  /// `Electronic Exams Results`
  String get ElectronicExamsResults {
    return Intl.message(
      'Electronic Exams Results',
      name: 'ElectronicExamsResults',
      desc: '',
      args: [],
    );
  }

  /// `Rating`
  String get Rating {
    return Intl.message('Rating', name: 'Rating', desc: '', args: []);
  }

  /// `Grade`
  String get Grade {
    return Intl.message('Grade', name: 'Grade', desc: '', args: []);
  }

  /// `Course`
  String get Course {
    return Intl.message('Course', name: 'Course', desc: '', args: []);
  }

  /// `Results not published yet`
  String get Resultsnotpublishedyet {
    return Intl.message(
      'Results not published yet',
      name: 'Resultsnotpublishedyet',
      desc: '',
      args: [],
    );
  }

  /// `Attendance Days`
  String get AttendanceDays {
    return Intl.message(
      'Attendance Days',
      name: 'AttendanceDays',
      desc: '',
      args: [],
    );
  }

  /// `Days`
  String get Days {
    return Intl.message('Days', name: 'Days', desc: '', args: []);
  }

  /// `Total Grades`
  String get TotalGrades {
    return Intl.message(
      'Total Grades',
      name: 'TotalGrades',
      desc: '',
      args: [],
    );
  }

  /// `Session Attendance`
  String get SessionAttendance {
    return Intl.message(
      'Session Attendance',
      name: 'SessionAttendance',
      desc: '',
      args: [],
    );
  }

  /// `Completed Quizzes`
  String get CompletedQuizzes {
    return Intl.message(
      'Completed Quizzes',
      name: 'CompletedQuizzes',
      desc: '',
      args: [],
    );
  }

  /// `Overall Progress`
  String get OverallProgress {
    return Intl.message(
      'Overall Progress',
      name: 'OverallProgress',
      desc: '',
      args: [],
    );
  }

  /// `Remaining Quizzes`
  String get RemainingQuizzes {
    return Intl.message(
      'Remaining Quizzes',
      name: 'RemainingQuizzes',
      desc: '',
      args: [],
    );
  }

  /// `Current Courses`
  String get CurrentCourses {
    return Intl.message(
      'Current Courses',
      name: 'CurrentCourses',
      desc: '',
      args: [],
    );
  }

  /// `Full Name is required`
  String get FullNameisrequired {
    return Intl.message(
      'Full Name is required',
      name: 'FullNameisrequired',
      desc: '',
      args: [],
    );
  }

  /// `National ID is required`
  String get NationalIDisrequired {
    return Intl.message(
      'National ID is required',
      name: 'NationalIDisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get Emailisrequired {
    return Intl.message(
      'Email is required',
      name: 'Emailisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get Pleaseenteravalidemail {
    return Intl.message(
      'Please enter a valid email',
      name: 'Pleaseenteravalidemail',
      desc: '',
      args: [],
    );
  }

  /// `Password is required`
  String get Passwordisrequired {
    return Intl.message(
      'Password is required',
      name: 'Passwordisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number is required`
  String get PhoneNumberisrequired {
    return Intl.message(
      'Phone Number is required',
      name: 'PhoneNumberisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get Pleaseenteravalidphonenumber {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'Pleaseenteravalidphonenumber',
      desc: '',
      args: [],
    );
  }

  /// `Country is required`
  String get Countryisrequired {
    return Intl.message(
      'Country is required',
      name: 'Countryisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Government is required`
  String get Governmentisrequired {
    return Intl.message(
      'Government is required',
      name: 'Governmentisrequired',
      desc: '',
      args: [],
    );
  }

  /// `City is required`
  String get Cityisrequired {
    return Intl.message(
      'City is required',
      name: 'Cityisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Religion is required`
  String get Religionisrequired {
    return Intl.message(
      'Religion is required',
      name: 'Religionisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Job is required`
  String get Jobisrequired {
    return Intl.message(
      'Job is required',
      name: 'Jobisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Work Place is required`
  String get WorkPlaceisrequired {
    return Intl.message(
      'Work Place is required',
      name: 'WorkPlaceisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Password must contain a number`
  String get Passwordmustcontainanumber {
    return Intl.message(
      'Password must contain a number',
      name: 'Passwordmustcontainanumber',
      desc: '',
      args: [],
    );
  }

  /// `Password must contain an uppercase letter`
  String get Passwordmustcontainanuppercaseletter {
    return Intl.message(
      'Password must contain an uppercase letter',
      name: 'Passwordmustcontainanuppercaseletter',
      desc: '',
      args: [],
    );
  }

  /// `Password must contain a lowercase letter`
  String get Passwordmustcontainalowercaseletter {
    return Intl.message(
      'Password must contain a lowercase letter',
      name: 'Passwordmustcontainalowercaseletter',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get Passwordmustbeatleast8characters {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'Passwordmustbeatleast8characters',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get Passwordsdonotmatch {
    return Intl.message(
      'Passwords do not match',
      name: 'Passwordsdonotmatch',
      desc: '',
      args: [],
    );
  }

  /// `Confirm password is required`
  String get Confirmpasswordisrequired {
    return Intl.message(
      'Confirm password is required',
      name: 'Confirmpasswordisrequired',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get Refresh {
    return Intl.message('Refresh', name: 'Refresh', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
