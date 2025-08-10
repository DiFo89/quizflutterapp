import 'package:quizgameflutterapp/core/data/mapper/user_mapper.dart';
import 'package:quizgameflutterapp/core/data/sqlite/request/new_user_model.dart';
import 'package:quizgameflutterapp/core/data/sqlite/services/sqlite3_user_service.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';

class Sqlite3UserUtil {
  final Sqlite3UserService _service;

  Sqlite3UserUtil(this._service);

  Future<ResponseModel<List<UserModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data: response.data?.map((el) => UserMapper.toLogicModel(el)!).toList(),
    );
  }

  Future<ResponseModel<UserModel>> createOne(NewUserModel user) async {
    final response = await _service.createOne(user);
    return response.clone(data: UserMapper.toLogicModel(response.data));
  }

  Future<ResponseModel<List<UserModel>>> createMany(
    List<NewUserModel> users,
  ) async {
    final response = await _service.createMany(users);
    return response.clone(
      data:
          response.data?.map((el) {
            return UserMapper.toLogicModel(el)!;
          }).toList(),
    );
  }

  Future<ResponseModel> delById(int id) async {
    return await _service.delById(id);
  }

  Future<ResponseModel<UserModel>> update(UserModel user) async {
    final response = await _service.update(user);
    return response.clone(data: UserMapper.toLogicModel(response.data));
  }

  Future<ResponseModel> initTable() async {
    return await _service.initTable();
  }
}
