import 'package:quizgameflutterapp/core/data/sqlite/request/new_user_model.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';

import '../models/response_model.dart';

abstract class UserRepository {
  Future<ResponseModel> initTable();

  Future<ResponseModel<UserModel>> createOne(NewUserModel user);
  Future<ResponseModel<List<UserModel>>> createMany(List<NewUserModel> users);
  Future<ResponseModel<UserModel>> update(UserModel user);
  Future<ResponseModel> deleteById(int id);

  Future<ResponseModel<List<UserModel>>> getAll();
}
