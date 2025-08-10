class UserJsonModel {
  final int id;
  final String name;
  final String password;
  final int experience;

  UserJsonModel({
    required this.id,
    required this.name,
    required this.password,
    required this.experience,
  });

  UserJsonModel.fromMap(Map<String, dynamic> data)
    : id = data['id'],
      name = data['name'],
      password = data['password'],
      experience = data['experience'];

  static List<UserJsonModel> fromDataList(List list) {
    return list.map((el) => UserJsonModel.fromMap(el)).toList();
  }
}
