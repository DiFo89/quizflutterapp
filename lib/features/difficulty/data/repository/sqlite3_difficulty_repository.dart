import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/difficulty/data/sqlite/request/new_difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/repository/difficulty_repository.dart';

import '../sqlite/sqlite3_difficulty_util.dart';

class Sqlite3DifficultyRepository implements DifficultyRepository {
  final Sqlite3DifficultyUtil _util;

  Sqlite3DifficultyRepository(this._util);

  @override
  Future<ResponseModel> createMany(
    List<NewDifficultyModel> difficulties,
  ) async {
    return await _util.createMany(difficulties);
  }

  @override
  Future<ResponseModel> createOne(NewDifficultyModel difficulty) async {
    return await _util.createOne(difficulty);
  }

  @override
  Future<ResponseModel> deleteById(int id) async {
    return await _util.delById(id);
  }

  @override
  Future<ResponseModel<List<DifficultyModel>>> getAll() async {
    return await _util.getAll();
  }

  @override
  Future<ResponseModel> initTable() async {
    return await _util.initTable();
  }

  @override
  Future<ResponseModel> update(DifficultyModel difficulty) async {
    return await _util.update(difficulty);
  }
}
