import 'package:edu_hub/features/quizzes/model/question_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuizState {
  const QuizState({
    required this.questions,
    required this.currentIndex,
    required this.selectedChoices,
    required this.essayAnswers,
  });

  final List<QuestionModel> questions;
  final int currentIndex;
  final Map<int, String> selectedChoices;
  final Map<int, String> essayAnswers;

  QuizState copyWith({
    List<QuestionModel>? questions,
    int? currentIndex,
    Map<int, String>? selectedChoices,
    Map<int, String>? essayAnswers,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedChoices: selectedChoices ?? this.selectedChoices,
      essayAnswers: essayAnswers ?? this.essayAnswers,
    );
  }
}

class QuizCubit extends Cubit<QuizState> {
  QuizCubit()
    : super(
        QuizState(
          questions: _sampleQuestions,
          currentIndex: 0,
          selectedChoices: const {},
          essayAnswers: const {},
        ),
      );

  void setCurrentIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  void nextQuestion() {
    if (state.currentIndex < state.questions.length - 1) {
      emit(state.copyWith(currentIndex: state.currentIndex + 1));
    }
  }

  void previousQuestion() {
    if (state.currentIndex > 0) {
      emit(state.copyWith(currentIndex: state.currentIndex - 1));
    }
  }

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
}

final List<QuestionModel> _sampleQuestions = [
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
