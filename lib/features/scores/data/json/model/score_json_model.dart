class ScoreJsonModel {
  final int id;
  final int userId;
  final int score;
  final DateTime date;

  ScoreJsonModel({
    required this.id,
    required this.date,
    required this.score,
    required this.userId,
  });

  ScoreJsonModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      userId = data['user_id'],
      score = data['score'],
      date = data['date'];

  static List<ScoreJsonModel> fromDataList(List list) {
    return list.map((el) => ScoreJsonModel.fromMap(el)).toList();
  }
}
