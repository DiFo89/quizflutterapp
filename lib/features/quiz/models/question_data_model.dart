class QuestionDataModel {
  final int id;
  final String text;
  final int categoryId;
  final int difficultyId;

  QuestionDataModel(
      {required this.id,
      required this.text,
      required this.categoryId,
      required this.difficultyId});

  QuestionDataModel.fromMap(Map<String, dynamic> data)
      : id = data['id'],
        text = data['text'],
        categoryId = data['categoryId'],
        difficultyId = data['difficultyId'];

  static List<QuestionDataModel> fromDataList(List list) {
    return list.map((el) => QuestionDataModel.fromMap(el)).toList();
  }
}
