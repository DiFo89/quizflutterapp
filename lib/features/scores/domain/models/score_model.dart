class ScoreModel {
  final int id;
  final int userId;
  final int score;
  final DateTime date;

  ScoreModel(
      {required this.id,
      required this.userId,
      required this.score,
      required this.date});
}
