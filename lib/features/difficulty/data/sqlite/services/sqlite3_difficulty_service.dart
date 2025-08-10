import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/core/extensions/sqlite_extesion.dart';
import 'package:quizgameflutterapp/features/difficulty/data/sqlite/request/new_difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';
import 'package:sqlite3/sqlite3.dart';

import '../models/difficulty_data_model.dart';

class Sqlite3DifficultyService {
  final Database _database;

  Sqlite3DifficultyService(this._database);

  Future<ResponseModel<List<DifficultyDataModel>>> getAll() async {
    final ResponseModel<List<DifficultyDataModel>> response =
        ResponseModel<List<DifficultyDataModel>>();
    try {
      final request = _database.prepare('''select * from difficulties''');
      final result = request.select();
      request.dispose();
      List<Map<String, dynamic>> data = result.toMap();
      response.data = DifficultyDataModel.fromDataList(data);
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> createOne(NewDifficultyModel diff) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into difficulties(name, experience_scale, color, id) values(?, ?, ?, ?)''',
      );
      request.execute([diff.name, diff.expScale, diff.color, diff.id]);
      response.statusCode = 200;
      request.dispose();
      _database.execute("COMMIT");
    } catch (error) {
      response.errorMessage = error.toString();
      _database.execute('ROLLBACK');
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> createMany(List<NewDifficultyModel> diffs) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into difficulties(name, experience_scale, color, id) values(?, ?, ?, ?)''',
      );
      for (var usr in diffs) {
        request.execute([usr.name, usr.expScale, usr.color, usr.id]);
      }
      request.dispose();
      response.statusCode = 200;
      _database.execute("COMMIT");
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
      final request = _database.prepare(
        '''DELETE FROM difficulties WHERE id = ?''',
      );
      request.execute([id]);
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> update(DifficultyModel diff) async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare(
        '''UPDATE difficulties Set name = ?, experience_scale = ? color = ? WHERE id = ?''',
      );
      request.execute([diff.name, diff.expScale, diff.color, diff.id]);
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> initTable() async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare('''
      CREATE TABLE IF NOT EXISTS difficulties (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        experience_scale DOUBLE NOT NULL,
        color TEXT NOT NULL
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
