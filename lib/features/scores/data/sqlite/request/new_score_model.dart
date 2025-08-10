class NewScoreModel {
  final int score;
  final int userId;
  final DateTime date;
  final int? id;

  NewScoreModel({
    required this.score,
    required this.userId,
    required this.date,
    this.id,
  });
}
