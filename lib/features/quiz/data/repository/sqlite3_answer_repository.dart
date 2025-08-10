import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/sqlite3_answer_util.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/repository/answer_repository.dart';

class Sqlite3AnswerRepository implements AnswerRepository {
  final Sqlite3AnswerUtil _util;

  Sqlite3AnswerRepository(this._util);

  @override
  Future<ResponseModel> createMany(List<NewAnswerModel> answers) async {
    return _util.createMany(answers);
  }

  @override
  Future<ResponseModel> createOne(NewAnswerModel answer) async {
    return _util.createOne(answer);
  }

  @override
  Future<ResponseModel> deleteById(int id) async {
    return _util.delById(id);
  }

  @override
  Future<ResponseModel<List<AnswerModel>>> getAll() async {
    return _util.getAll();
  }

  @override
  Future<ResponseModel> initTable() async {
    return _util.initTable();
  }

  @override
  Future<ResponseModel> update(AnswerModel answer) async {
    return _util.update(answer);
  }
}
