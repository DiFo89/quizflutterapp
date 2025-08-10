class ScoreDataModel {
  final int id;
  final int score;
  final int userId;
  final String date;

  ScoreDataModel({
    required this.id,
    required this.score,
    required this.userId,
    required this.date,
  });

  ScoreDataModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      score = data['score'],
      userId = data['user_id'],
      date = data['date'];

  static List<ScoreDataModel> fromDataList(List list) {
    return list.map((el) => ScoreDataModel.fromMap(el)).toList();
  }
}
