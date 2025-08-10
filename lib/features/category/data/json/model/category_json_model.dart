class CategoryJsonModel {
  final int id;
  final String name;
  final String description;

  CategoryJsonModel({
    required this.id,
    required this.name,
    required this.description,
  });

  CategoryJsonModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      name = data['name'],
      description = data['description'];

  static List<CategoryJsonModel> fromDataList(List list) {
    return list.map((el) => CategoryJsonModel.fromMap(el)).toList();
  }
}
