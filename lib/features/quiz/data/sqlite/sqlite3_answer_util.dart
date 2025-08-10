import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/mapper/answer_mapper.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/services/sqlite3_answer_service.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';

class Sqlite3AnswerUtil {
  final Sqlite3AnswerService _service;

  Sqlite3AnswerUtil(this._service);

  Future<ResponseModel<List<AnswerModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data: response.data?.map((el) => AnswerMapper.toLogicModel(el)).toList(),
    );
  }

  Future<ResponseModel> createOne(NewAnswerModel answer) async {
    return await _service.createOne(answer);
  }

  Future<ResponseModel> createMany(List<NewAnswerModel> answers) async {
    return await _service.createMany(answers);
  }

  Future<ResponseModel> delById(int id) async {
    return await _service.delById(id);
  }

  Future<ResponseModel> update(AnswerModel answer) async {
    return await _service.update(answer);
  }

  Future<ResponseModel> initTable() async {
    return await _service.initTable();
  }
}
