class AnswerJsonModel {
  final int id;
  final String text;
  final bool isRight;
  final int questionId;

  AnswerJsonModel({
    required this.id,
    required this.text,
    required this.isRight,
    required this.questionId,
  });

  AnswerJsonModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      text = data['text'],
      isRight = data['isRight'],
      questionId = data['questionId'];

  static List<AnswerJsonModel> fromDataList(List list) {
    return list.map((el) => AnswerJsonModel.fromMap(el)).toList();
  }
}
