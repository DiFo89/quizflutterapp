class CategoryDataModel {
  final int id;
  final String name;
  final String description;

  CategoryDataModel({
    required this.id,
    required this.name,
    required this.description,
  });

  CategoryDataModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      name = data['name'],
      description = data['description'];

  static List<CategoryDataModel> fromDataList(List list) {
    return list.map((el) => CategoryDataModel.fromMap(el)).toList();
  }
}
