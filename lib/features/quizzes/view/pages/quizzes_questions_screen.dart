import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/all_container_big_shadow.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/number_container.dart';
import 'package:edu_hub/features/quizzes/model/question_model.dart';
import 'package:edu_hub/features/quizzes/view/widgets/question_container.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quizzes_questions_header.dart';
import 'package:edu_hub/features/quizzes/viewmodel/timer/cubit/timer_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class QuizzesQuestionsScreen extends StatefulWidget {
  const QuizzesQuestionsScreen({super.key});
  static String routeName = '/quizzes_questions';

  @override
  State<QuizzesQuestionsScreen> createState() => _QuizzesQuestionsScreenState();
}

class _QuizzesQuestionsScreenState extends State<QuizzesQuestionsScreen> {
  PageController controller = PageController();
  int currentPage = 0;
  late TimerCubit timerCubit;

  @override
  void initState() {
    timerCubit = context.read<TimerCubit>();
    timerCubit.startTimer();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    timerCubit.stopTimer();
    super.dispose();
  }

  List<QuestionModel> testQuestions = [
    MultipleChoice(
      question: 'What is the definition of Artificial Intelligence?',
      options: [
        'The simulation of human intelligence processes by machines, especially computer systems.',
        'The study of algorithms that can learn from and make predictions on data.',
        'The ability of a machine to perform tasks that typically require human intelligence.',
        'All of the above.',
      ],
      correctAnswer:
          'The simulation of human intelligence processes by machines, especially computer systems.',
    ),
    EssayQuestion(
      question:
          'Explain the difference between supervised and unsupervised learning.',
    ),
    MultipleChoice(
      question: 'What is the definition of Artificial Intelligence?',
      options: [
        'The simulation of human intelligence processes by machines, especially computer systems.',
        'The study of algorithms that can learn from and make predictions on data.',
        'The ability of a machine to perform tasks that typically require human intelligence.',
        'All of the above.',
      ],
      correctAnswer:
          'The simulation of human intelligence processes by machines, especially computer systems.',
    ),
    MultipleChoice(
      question: 'What is the definition of Artificial Intelligence?',
      options: [
        'The simulation of human intelligence processes by machines, especially computer systems.',
        'The study of algorithms that can learn from and make predictions on data.',
        'The ability of a machine to perform tasks that typically require human intelligence.',
        'All of the above.',
      ],
      correctAnswer:
          'The simulation of human intelligence processes by machines, especially computer systems.',
    ),
    EssayQuestion(
      question:
          'Explain the difference between supervised and unsupervised learning.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: customAllAppBar(context, context.text.Quizzes),
      body: SafeArea(
        child: ListView(
          children: [
            QuizzesQuestionsHeader(
              indexLength: testQuestions.length,
              currentIndex: currentPage,
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height,
              child: PageView(
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                controller: controller,
                physics: NeverScrollableScrollPhysics(),
                children: List.generate(
                  testQuestions.length,
                  (index) => QuestionContainer(
                    question: testQuestions[index],
                    index: index,
                  ),
                ),
              ),
            ),
            AllContainerBigShadow(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.text.QuestionNavigation,
                    style: context.textTheme.displayLarge,
                  ),
                  Gap(AppPadding.as12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      5,
                      (index) => NumberContainer(
                        color: currentPage == index
                            ? kPrimaryColor
                            : currentPage > index
                            ? kDarkGreen
                            : kBlack,
                        num: index + 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(AppPadding.as24),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.as16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kTitleBackground,
                      ),
                      onPressed: () {
                        controller.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(
                            Icons.arrow_back_ios_rounded,
                            color: kBlack.withAlpha(200),
                            size: AppWidths.as16,
                          ),
                          Text(
                            context.text.Previous,
                            style: context.textTheme.bodyMedium!.copyWith(
                              color: kBlack.withAlpha(200),
                            ),
                          ),
                          SizedBox(),
                        ],
                      ),
                    ),
                  ),
                  Gap(AppPadding.as8),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: currentPage == testQuestions.length - 1
                            ? kDarkGreen
                            : kPrimaryColor,
                      ),
                      onPressed: () {
                        controller.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(),
                          Text(
                            currentPage == testQuestions.length - 1
                                ? context.text.SubmitQuiz
                                : context.text.Next,
                            style: context.textTheme.bodyMedium!.copyWith(
                              color: kWhite,
                            ),
                          ),
                          Icon(
                            currentPage == testQuestions.length - 1
                                ? CupertinoIcons.paperplane
                                : Icons.arrow_forward_ios_rounded,
                            color: kWhite,
                            size: AppWidths.as16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(AppPadding.as24),
          ],
        ),
      ),
    );
  }
}
