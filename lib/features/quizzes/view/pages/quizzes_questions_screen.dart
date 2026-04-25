import 'package:edu_hub/core/routing/routes_manager.dart';
import 'package:edu_hub/core/widgets/Drawer/custom_drawer.dart';
import 'package:edu_hub/core/widgets/custom_all_app_bar/custom_all_app_bar.dart';
import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/features/quizzes/view/pages/quizzes_answers_screen.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quiz_navigation_buttons.dart';
import 'package:edu_hub/features/quizzes/view/widgets/question_container.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quiz_navigation_panel.dart';
import 'package:edu_hub/features/quizzes/view/widgets/quizzes_questions_header.dart';
import 'package:edu_hub/features/quizzes/viewmodel/quiz/quiz_cubit.dart';
import 'package:edu_hub/features/quizzes/viewmodel/timer/timer_cubit.dart';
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
        final bool isTimerFinished = context.select<TimerCubit, bool>(
          (timerCubit) => timerCubit.state.startTime == 0,
        );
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
                QuizNavigationPanel(
                  currentPage: currentPage,
                  totalQuestions: totalQuestions,
                ),
                Gap(AppPadding.as24),
                QuizNavigationButtons(
                  currentPage: currentPage,
                  totalQuestions: totalQuestions,
                  isTimerFinished: isTimerFinished,
                  onTimerFinished: () {
                    context.read<QuizCubit>().setCurrentIndex(0);
                    RoutesManager.to(context, QuizzesAnswersScreen.routeName);
                  },
                  onPrevious: () {
                    _controller.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                    context.read<QuizCubit>().previousQuestion();
                  },
                  onNext: () {
                    if (currentPage == totalQuestions - 1) {
                      context.read<QuizCubit>().setCurrentIndex(0);
                      RoutesManager.to(context, QuizzesAnswersScreen.routeName);
                      return;
                    }
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                    context.read<QuizCubit>().nextQuestion();
                  },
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
