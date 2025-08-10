class DifficultyJsonModel {
  final int id;
  final String name;
  final double expScale;
  final String color;

  DifficultyJsonModel({
    required this.id,
    required this.name,
    required this.expScale,
    required this.color,
  });

  DifficultyJsonModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      name = data['name'],
      expScale = data['experience_scale'],
      color = data['color'];

  static List<DifficultyJsonModel> fromDataList(List list) {
    return list.map((el) => DifficultyJsonModel.fromMap(el)).toList();
  }
}
