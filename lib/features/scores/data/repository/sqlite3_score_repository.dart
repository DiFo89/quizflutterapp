import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/request/new_score_model.dart';

import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';

import '../../domain/repository/score_repository.dart';
import '../sqlite/sqlite3_score_util.dart';

class Sqlite3ScoreRepository implements ScoreRepository {
  final Sqlite3ScoreUtil _util;

  Sqlite3ScoreRepository(this._util);

  @override
  Future<ResponseModel<List<ScoreModel>>> createMany(
    List<NewScoreModel> scores,
  ) async {
    return await _util.createMany(scores);
  }

  @override
  Future<ResponseModel<ScoreModel>> createOne(NewScoreModel score) async {
    return await _util.createOne(score);
  }

  @override
  Future<ResponseModel> deleteById(int id) async {
    return await _util.delById(id);
  }

  @override
  Future<ResponseModel<List<ScoreModel>>> getAll() async {
    return await _util.getAll();
  }

  @override
  Future<ResponseModel> initTable() async {
    return await _util.initTable();
  }

  @override
  Future<ResponseModel> update(ScoreModel score) async {
    return await _util.update(score);
  }
}
