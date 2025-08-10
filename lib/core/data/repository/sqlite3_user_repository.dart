import 'package:quizgameflutterapp/core/data/sqlite/request/new_user_model.dart';
import 'package:quizgameflutterapp/core/data/sqlite/sqlite3_user_util.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';
import 'package:quizgameflutterapp/core/domain/repositories/user_repository.dart';

class Sqlite3UserRepository implements UserRepository {
  final Sqlite3UserUtil _util;

  Sqlite3UserRepository(this._util);

  @override
  Future<ResponseModel<List<UserModel>>> createMany(
    List<NewUserModel> users,
  ) async {
    return await _util.createMany(users);
  }

  @override
  Future<ResponseModel<UserModel>> createOne(NewUserModel user) async {
    return await _util.createOne(user);
  }

  @override
  Future<ResponseModel> deleteById(int id) async {
    return await _util.delById(id);
  }

  @override
  Future<ResponseModel<List<UserModel>>> getAll() async {
    return await _util.getAll();
  }

  @override
  Future<ResponseModel> initTable() async {
    return await _util.initTable();
  }

  @override
  Future<ResponseModel<UserModel>> update(UserModel user) async {
    return await _util.update(user);
  }
}
