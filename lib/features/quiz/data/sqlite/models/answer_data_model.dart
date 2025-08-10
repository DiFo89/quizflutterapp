class AnswerDataModel {
  final int id;
  final String text;
  final int isRight;
  final int questionId;

  AnswerDataModel({
    required this.id,
    required this.text,
    required this.isRight,
    required this.questionId,
  });

  AnswerDataModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      text = data['text'],
      isRight = data['is_right'],
      questionId = data['question_id'];
  static List<AnswerDataModel> fromDataList(List list) {
    return list.map((el) => AnswerDataModel.fromMap(el)).toList();
  }
}
