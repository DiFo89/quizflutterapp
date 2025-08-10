import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/core/extensions/sqlite_extesion.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/models/answer_data_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';
import 'package:sqlite3/sqlite3.dart';

class Sqlite3AnswerService {
  final Database _database;
  Sqlite3AnswerService(this._database);

  Future<ResponseModel<List<AnswerDataModel>>> getAll() async {
    final ResponseModel<List<AnswerDataModel>> response =
        ResponseModel<List<AnswerDataModel>>();
    try {
      final request = _database.prepare('''select * from answers''');
      final result = request.select();
      request.dispose();
      List<Map<String, dynamic>> data = result.toMap();
      response.data = AnswerDataModel.fromDataList(data);
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel<List<AnswerDataModel>>> getByQuestionId(
    int questionId,
  ) async {
    final ResponseModel<List<AnswerDataModel>> response =
        ResponseModel<List<AnswerDataModel>>();
    try {
      final request = _database.prepare(
        '''select * from answers where question_id = ?''',
      );
      final result = request.select([questionId]);
      request.dispose();
      List<Map<String, dynamic>> data = result.toMap();
      response.data = AnswerDataModel.fromDataList(data);
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> createOne(NewAnswerModel answer) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into answers(text, question_id, is_right, id) values(?, ?, ?, ?)''',
      );
      request.execute([
        answer.text,
        answer.questionId,
        answer.isRight,
        answer.id,
      ]);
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

  Future<ResponseModel> createMany(List<NewAnswerModel> answers) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into answers(text, question_id, is_right, id) values(?, ?, ?, ?)''',
      );
      for (var usr in answers) {
        request.execute([usr.text, usr.questionId, usr.isRight, usr.id]);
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
      final request = _database.prepare('''DELETE FROM answers WHERE id = ?''');
      request.execute([id]);
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> update(AnswerModel answer) async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare(
        '''UPDATE answers Set text = ?, question_id = ?, is_right = ? WHERE id = ?''',
      );
      request.execute([
        answer.text,
        answer.questionId,
        answer.isRight,
        answer.id,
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
      final request2 = _database.prepare('''
      CREATE TABLE IF NOT EXISTS answers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        text TEXT NOT NULL,
        is_right INTEGER NOT NULL,
        question_id INTEGER NOT NULL,
        FOREIGN KEY (question_id) REFERENCES questions(id)
      )
    ''');
      request2.execute();
      request2.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }
}
