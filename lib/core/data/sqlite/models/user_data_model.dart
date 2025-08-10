class UserDataModel {
  final int id;
  final String name;
  final String password;
  final int experience;

  UserDataModel(
      {required this.id,
      required this.name,
      required this.password,
      required this.experience});

  UserDataModel.fromMap(Map<String, dynamic> data)
      : id = data['id'],
        name = data['name'],
        password = data['password'],
        experience = data['experience'];

  static List<UserDataModel> fromDataList(List list) {
    return list.map((el) => UserDataModel.fromMap(el)).toList();
  }
}
