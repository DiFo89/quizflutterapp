class DifficultyDataModel {
  final int id;
  final String name;
  final double expScale;
  final String color;

  DifficultyDataModel({
    required this.id,
    required this.name,
    required this.expScale,
    required this.color,
  });

  DifficultyDataModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      name = data['name'],
      expScale = data['experience_scale'],
      color = data['color'];

  static List<DifficultyDataModel> fromDataList(List list) {
    return list.map((el) => DifficultyDataModel.fromMap(el)).toList();
  }
}
