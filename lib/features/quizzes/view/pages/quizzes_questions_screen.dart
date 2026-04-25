import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/all_container_big_shadow.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/number_container.dart';
import 'package:edu_hub/features/quizzes/view/widgets/question_container.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quizzes_questions_header.dart';
import 'package:edu_hub/features/quizzes/viewmodel/quiz/quiz_cubit.dart';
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
  final PageController _controller = PageController();
  late final TimerCubit _timerCubit;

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

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final int currentPage = state.currentIndex;
        final int totalQuestions = state.questions.length;
        return Scaffold(
          drawer: const CustomDrawer(),
          appBar: customAllAppBar(context, context.text.Quizzes),
          body: SafeArea(
            child: ListView(
              children: [
                QuizzesQuestionsHeader(
                  indexLength: totalQuestions,
                  currentIndex: currentPage,
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: PageView(
                    onPageChanged: (value) {
                      // OLD UI LOGIC (commented as requested):
                      // setState(() {
                      //   currentPage = value;
                      // });
                      context.read<QuizCubit>().setCurrentIndex(value);
                    },
                    controller: _controller,
                    physics: const NeverScrollableScrollPhysics(),
                    children: List.generate(
                      totalQuestions,
                      (index) => QuestionContainer(
                        question: state.questions[index],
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
                          totalQuestions,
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
                            _controller.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                            context.read<QuizCubit>().previousQuestion();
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
                              const SizedBox(),
                            ],
                          ),
                        ),
                      ),
                      Gap(AppPadding.as8),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: currentPage == totalQuestions - 1
                                ? kDarkGreen
                                : kPrimaryColor,
                          ),
                          onPressed: () {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                            context.read<QuizCubit>().nextQuestion();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SizedBox(),
                              Text(
                                currentPage == totalQuestions - 1
                                    ? context.text.SubmitQuiz
                                    : context.text.Next,
                                style: context.textTheme.bodyMedium!.copyWith(
                                  color: kWhite,
                                ),
                              ),
                              Icon(
                                currentPage == totalQuestions - 1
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
      },
    );
  }
}
