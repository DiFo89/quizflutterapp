import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_question_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/repository/question_repository.dart';

import '../sqlite/sqlite3_question_util.dart';

class Sqlite3QuestionRepository implements QuestionRepository {
  final Sqlite3QuestionUtil _util;

  Sqlite3QuestionRepository(this._util);

  @override
  Future<ResponseModel> createMany(List<NewQuestionModel> questions) async {
    return await _util.createMany(questions);
  }

  @override
  Future<ResponseModel> createOne(NewQuestionModel question) async {
    return await _util.createOne(question);
  }

  @override
  Future<ResponseModel> deleteById(int id) async {
    return await _util.delById(id);
  }

  @override
  Future<ResponseModel<List<QuestionModel>>> getAll() async {
    return await _util.getAll();
  }

  @override
  Future<ResponseModel> initTable() async {
    return await _util.initTable();
  }

  @override
  Future<ResponseModel> update(QuestionModel question) async {
    return await _util.update(question);
  }
}
