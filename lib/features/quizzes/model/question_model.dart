abstract class QuestionModel {
  final String question;
  QuestionModel({required this.question});
}

class MultipleChoice extends QuestionModel {
  final List<String> options;
  final String correctAnswer;
  MultipleChoice({
    required super.question,
    required this.options,
    required this.correctAnswer,
  });
}

class EssayQuestion extends QuestionModel {
  EssayQuestion({required super.question});
}
