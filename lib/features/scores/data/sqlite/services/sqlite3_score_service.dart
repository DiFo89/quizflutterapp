import 'package:quizgameflutterapp/core/extensions/sqlite_extesion.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/models/score_data_model.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/request/new_score_model.dart';
import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../../../core/domain/models/response_model.dart';

class Sqlite3ScoreService {
  final Database _database;

  Sqlite3ScoreService(this._database);

  Future<ResponseModel<List<ScoreDataModel>>> getAll() async {
    final ResponseModel<List<ScoreDataModel>> response =
        ResponseModel<List<ScoreDataModel>>();
    try {
      final request = _database.prepare('''select * from scores''');
      final result = request.select();
      request.dispose();
      List<Map<String, dynamic>> data = result.toMap();
      response.data = ScoreDataModel.fromDataList(data);
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel<ScoreDataModel>> createOne(NewScoreModel score) async {
    final ResponseModel<ScoreDataModel> response =
        ResponseModel<ScoreDataModel>();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into scores(user_id, score, date) values(?, ?, ?)''',
      );
      request.execute([score.userId, score.score, score.date.toString()]);
      response.statusCode = 200;
      request.dispose();
      _database.execute("COMMIT");

      final request2 = _database.prepare(
        '''select * from scores where id = ? or date = ?''',
      );
      final result = request2.select([score.id, score.date.toString()]);
      if (result.isNotEmpty) {
        response.data = ScoreDataModel.fromMap(result.first);
      }

      request2.dispose();
    } catch (error) {
      response.errorMessage = error.toString();
      _database.execute('ROLLBACK');
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel<List<ScoreDataModel>>> createMany(
    List<NewScoreModel> scores,
  ) async {
    final ResponseModel<List<ScoreDataModel>> response =
        ResponseModel<List<ScoreDataModel>>();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into scores(user_id, score, date) values(?, ?, ?)''',
      );
      for (var usr in scores) {
        request.execute([usr.userId, usr.score, usr.date.toString()]);
      }
      request.dispose();
      response.statusCode = 200;
      _database.execute("COMMIT");
      final request2 = _database.prepare(
        '''select * from scores where id = ? or date = ?''',
      );
      List<ScoreDataModel> list = [];
      for (int i = 0; i < scores.length; i++) {
        final result = request2.select([
          scores[i].id,
          scores[i].date.toString(),
        ]);
        if (result.isEmpty) {
          continue;
        }
        list.add(ScoreDataModel.fromMap(result.first));
      }
      response.data = list;
      request2.dispose();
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
      final request = _database.prepare('''DELETE FROM scores WHERE id = ?''');
      request.execute([id]);
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> update(ScoreModel score) async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare(
        '''UPDATE scores Set user_id = ?, score = ?, date = ?  WHERE id = ?''',
      );
      request.execute([
        score.userId,
        score.score,
        score.date.toString(),
        score.id,
      ]);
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
      CREATE TABLE IF NOT EXISTS scores (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        score INTEGER NOT NULL,
        date TEXT NOT NULL,
        user_id INTEGER NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users(id)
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
