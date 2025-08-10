class UserModel {
  final int id;
  final String name;
  final String password;
  final int experience;

  UserModel({
    required this.id,
    required this.name,
    required this.password,
    required this.experience,
  });

  UserModel clone({int? id, String? name, String? password, int? experience}) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      password: password ?? this.password,
      experience: experience ?? this.experience,
    );
  }
}
