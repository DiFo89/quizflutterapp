import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/core/extensions/sqlite_extesion.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_question_model.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../domain/models/question_model.dart';
import '../models/question_data_model.dart';

class Sqlite3QuestionService {
  final Database _database;

  Sqlite3QuestionService(this._database);

  Future<ResponseModel<List<QuestionDataModel>>> getAll() async {
    final ResponseModel<List<QuestionDataModel>> response =
        ResponseModel<List<QuestionDataModel>>();
    try {
      final request = _database.prepare('''select * from questions''');
      final result = request.select();
      request.dispose();
      List<Map<String, dynamic>> data = result.toMap();
      response.data = QuestionDataModel.fromDataList(data);
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> createOne(NewQuestionModel question) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into questions(text, category_id, difficulty_id, id) values(?, ?, ?, ?)''',
      );
      request.execute([
        question.text,
        question.categoryId,
        question.difficultyId,
        question.id,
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

  Future<ResponseModel> createMany(List<NewQuestionModel> questions) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into questions(text, category_id, difficulty_id, id) values(?, ?, ?, ?)''',
      );
      for (var usr in questions) {
        request.execute([usr.text, usr.categoryId, usr.difficultyId, usr.id]);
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
        '''DELETE FROM questions WHERE id = ?''',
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

  Future<ResponseModel> update(QuestionModel question) async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare(
        '''UPDATE questions Set text = ?, category_id = ?, difficulty_id = ?  WHERE id = ?''',
      );
      request.execute([
        question.text,
        question.categoryId,
        question.difficultyId,
        question.id,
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
      CREATE TABLE IF NOT EXISTS questions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        difficulty_id INTEGER NOT NULL,
        category_id INTEGER NOT NULL,
        text TEXT NOT NULL,
        FOREIGN KEY (category_id) REFERENCES categories(id)
        FOREIGN KEY (difficulty_id) REFERENCES difficulties(id)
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
