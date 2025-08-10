class NewAnswerModel {
  final String text;
  final bool isRight;
  final int questionId;
  final int? id;

  NewAnswerModel({
    required this.text,
    required this.isRight,
    required this.questionId,
    this.id,
  });
}
