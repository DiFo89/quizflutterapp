import 'package:quizgameflutterapp/core/data/sqlite/request/new_user_model.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';
import 'package:quizgameflutterapp/core/extensions/sqlite_extesion.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../domain/models/response_model.dart';
import '../models/user_data_model.dart';

class Sqlite3UserService {
  final Database _database;

  Sqlite3UserService(this._database);

  Future<ResponseModel<List<UserDataModel>>> getAll() async {
    final ResponseModel<List<UserDataModel>> response =
        ResponseModel<List<UserDataModel>>();
    try {
      final request = _database.prepare('''select * from users''');
      final result = request.select();
      request.dispose();
      List<Map<String, dynamic>> data = result.toMap();
      response.data = UserDataModel.fromDataList(data);
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel<UserDataModel>> createOne(NewUserModel userModel) async {
    final ResponseModel<UserDataModel> response =
        ResponseModel<UserDataModel>();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into users(name, password, experience, id) values(?, ?, ?, ?)''',
      );
      request.execute([
        userModel.name,
        userModel.password,
        userModel.experience,
        userModel.id,
      ]);
      response.statusCode = 200;
      request.dispose();
      _database.execute("COMMIT");
      final request2 = _database.prepare(
        '''select * from users where id = ? or name = ?''',
      );
      final result2 = request2.select([userModel.id, userModel.name]);
      request2.dispose();
      if (result2.isNotEmpty) {
        response.data = UserDataModel.fromMap(result2.toMap().first);
      }
    } catch (error) {
      response.errorMessage = error.toString();
      _database.execute('ROLLBACK');
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel<List<UserDataModel>>> createMany(
    List<NewUserModel> userModels,
  ) async {
    final ResponseModel<List<UserDataModel>> response =
        ResponseModel<List<UserDataModel>>();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into users(name, password, experience, id) values(?, ?, ?, ?)''',
      );
      for (var usr in userModels) {
        request.execute([usr.name, usr.password, usr.experience, usr.id]);
      }
      request.dispose();
      response.statusCode = 200;
      _database.execute("COMMIT");
      final request2 = _database.prepare(
        '''select * from users where id = ? or name = ?''',
      );
      List<UserDataModel> list = [];
      for (int i = 0; i < userModels.length; i++) {
        final result2 = request2.select([userModels[i].id, userModels[i].name]);
        if (result2.isEmpty) {
          continue;
        }
        list.add(UserDataModel.fromMap(result2.toMap().first));
      }
      request2.dispose();
      response.data = list;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
      _database.execute('ROLLBACK');
    }
    return response;
  }

  Future<ResponseModel> delById(int id) async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare('''DELETE FROM users WHERE id = ?''');
      request.execute([id]);
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel<UserDataModel>> update(UserModel user) async {
    final ResponseModel<UserDataModel> response =
        ResponseModel<UserDataModel>();
    try {
      final request = _database.prepare(
        '''UPDATE users Set name = ?, password = ?, experience = ?  WHERE id = ?''',
      );
      request.execute([user.name, user.password, user.experience, user.id]);
      request.dispose();
      final request2 = _database.prepare(
        '''select * from users where id = ?''',
      );
      final result = request2.select([user.id]);
      request2.dispose();
      if (result.isNotEmpty) {
        response.data = UserDataModel.fromMap(result.toMap().first);
        response.statusCode = 200;
      }
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> initTable() async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare('''CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        password TEXT NOT NULL,
        experience INTEGER NOT NULL DEFAULT 0
      )
    ''');
      request.execute();
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }
}
