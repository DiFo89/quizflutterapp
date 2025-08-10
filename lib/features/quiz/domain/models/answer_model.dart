class AnswerModel {
  final int id;
  final String text;
  final bool isRight;
  final int questionId;

  AnswerModel({
    required this.id,
    required this.text,
    required this.isRight,
    required this.questionId,
  });
}
