import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/scores/data/mapper/score_mapper.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/request/new_score_model.dart';
import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';

import 'services/sqlite3_score_service.dart';

class Sqlite3ScoreUtil {
  final Sqlite3ScoreService _service;

  Sqlite3ScoreUtil(this._service);

  Future<ResponseModel<List<ScoreModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data: response.data?.map((el) => ScoreMapper.toLogicModel(el)!).toList(),
    );
  }

  Future<ResponseModel<ScoreModel>> createOne(NewScoreModel score) async {
    final response = await _service.createOne(score);
    return response.clone(data: ScoreMapper.toLogicModel(response.data));
  }

  Future<ResponseModel<List<ScoreModel>>> createMany(
    List<NewScoreModel> scores,
  ) async {
    final response = await _service.createMany(scores);
    return response.clone(data: ScoreMapper.fromDataListToLogic(response.data));
  }

  Future<ResponseModel> delById(int id) async {
    return await _service.delById(id);
  }

  Future<ResponseModel> update(ScoreModel score) async {
    return await _service.update(score);
  }

  Future<ResponseModel> initTable() async {
    return await _service.initTable();
  }
}
