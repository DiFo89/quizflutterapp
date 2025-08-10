class QuestionJsonModel {
  final int id;
  final String text;
  final int categoryId;
  final int difficultyId;

  QuestionJsonModel({
    required this.id,
    required this.text,
    required this.categoryId,
    required this.difficultyId,
  });

  QuestionJsonModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      text = data['text'],
      categoryId = data['categoryId'],
      difficultyId = data['difficultyId'];

  static List<QuestionJsonModel> fromDataList(List? list) {
    if (list == null) {
      return [];
    }
    return list.map((el) => QuestionJsonModel.fromMap(el)).toList();
  }
}
