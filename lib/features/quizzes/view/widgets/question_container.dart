import 'package:edu_hub/core/constants/app_sizes.dart';
import 'package:edu_hub/core/constants/colors.dart';
import 'package:edu_hub/core/extensions/text_extensions.dart';
import 'package:edu_hub/core/widgets/all_container_big_shadow.dart';
import 'package:edu_hub/core/widgets/number_container.dart';
import 'package:edu_hub/core/widgets/small_container_light_color.dart';
import 'package:edu_hub/features/quizzes/model/question_model.dart';
import 'package:edu_hub/features/quizzes/view/widgets/custom_radio_list_tile.dart';
import 'package:edu_hub/features/quizzes/viewmodel/quiz/quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class QuestionContainer extends StatelessWidget {
  const QuestionContainer({
    super.key,
    required this.question,
    required this.index,
  });
  final QuestionModel question;
  final int index;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final String selectedChoice = state.selectedChoices[index] ?? '';
        final String essayAnswer = state.essayAnswers[index] ?? '';
        return AllContainerBigShadow(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  NumberContainer(color: kPrimaryColor, num: index + 1),
                  Gap(AppPadding.as12),
                  SmallContainerLightColor(
                    color: kPrimaryColor,
                    child: Text(
                      context.text.MultipleChoice,
                      style: context.textTheme.displayMedium!.copyWith(
                        color: kTitleText,
                      ),
                    ),
                  ),
                  Gap(AppPadding.as12),
                  SmallContainerLightColor(
                    color: kPurple,
                    child: Text(
                      '20 ${context.text.points}',
                      style: context.textTheme.displayMedium!.copyWith(
                        color: kPurple,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(AppPadding.as16),
              Text(question.question, style: context.textTheme.bodyMedium),
              question is MultipleChoice
                  ? Builder(
                      builder: (context) {
                        final MultipleChoice mcq = question as MultipleChoice;
                        return RadioGroup<String>(
                          // OLD UI LOGIC (commented as requested):
                          // groupValue: '',
                          // onChanged: (value) {},
                          groupValue: selectedChoice,
                          onChanged: (value) {
                            if (value != null) {
                              context.read<QuizCubit>().selectChoice(
                                questionIndex: index,
                                value: value,
                              );
                            }
                          },
                          child: Column(
                            children: List.generate(
                              mcq.options.length,
                              (optionIndex) => CustomRadioListTile(
                                value: mcq.options[optionIndex],
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : Padding(
                      padding: EdgeInsets.symmetric(vertical: AppPadding.as16),
                      child: Column(
                        children: [
                          SizedBox(
                            height: AppHeights.as242,
                            child: TextFormField(
                              key: ValueKey('essay_${index}_$essayAnswer'),
                              initialValue: essayAnswer,
                              onChanged: (value) {
                                context.read<QuizCubit>().setEssayAnswer(
                                  questionIndex: index,
                                  value: value,
                                );
                              },
                              expands: true,
                              textAlignVertical: TextAlignVertical.top,
                              maxLines: null,
                              decoration: InputDecoration(
                                hint: Text(
                                  context
                                      .text
                                      .WriteyouranswerhereBeasdetailedaspossible,
                                  style: context.textTheme.labelSmall!.copyWith(
                                    color: kDescription,
                                  ),
                                ),
                                filled: false,
                              ),
                            ),
                          ),
                          Gap(AppPadding.as16),
                          Text(
                            context.text.TipYouranswerwillbeautomaticallygradedbyAI,
                            style: context.textTheme.labelSmall!.copyWith(
                              color: kDescription,
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
