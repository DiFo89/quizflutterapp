class NewQuestionModel {
  final String text;
  final int categoryId;
  final int difficultyId;
  final int? id;

  NewQuestionModel({
    required this.text,
    required this.categoryId,
    required this.difficultyId,
    this.id,
  });
}
