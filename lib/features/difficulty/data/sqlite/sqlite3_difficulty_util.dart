import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/difficulty/data/mapper/difficulty_mapper.dart';
import 'package:quizgameflutterapp/features/difficulty/data/sqlite/request/new_difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';
import 'services/sqlite3_difficulty_service.dart';

class Sqlite3DifficultyUtil {
  final Sqlite3DifficultyService _service;

  Sqlite3DifficultyUtil(this._service);

  Future<ResponseModel<List<DifficultyModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data:
          response.data
              ?.map((el) => DifficultyMapper.toLogicModel(el))
              .toList(),
    );
  }

  Future<ResponseModel> createOne(NewDifficultyModel difficulty) async {
    return await _service.createOne(difficulty);
  }

  Future<ResponseModel> createMany(List<NewDifficultyModel> diffs) async {
    return await _service.createMany(diffs);
  }

  Future<ResponseModel> delById(int id) async {
    return await _service.delById(id);
  }

  Future<ResponseModel> update(DifficultyModel difficulty) async {
    return await _service.update(difficulty);
  }

  Future<ResponseModel> initTable() async {
    return await _service.initTable();
  }
}
