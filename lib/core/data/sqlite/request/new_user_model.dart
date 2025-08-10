class NewUserModel {
  final String name;
  final String password;
  final int experience;
  final int? id;

  NewUserModel({
    required this.name,
    required this.password,
    this.experience = 0,
    this.id,
  });
}
