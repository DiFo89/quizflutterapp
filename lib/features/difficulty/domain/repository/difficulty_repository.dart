import 'package:quizgameflutterapp/features/difficulty/data/sqlite/request/new_difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';

import '../../../../core/domain/models/response_model.dart';

abstract class DifficultyRepository {
  Future<ResponseModel> initTable();

  Future<ResponseModel> createOne(NewDifficultyModel difficulty);
  Future<ResponseModel> createMany(List<NewDifficultyModel> difficulties);
  Future<ResponseModel> update(DifficultyModel difficulty);
  Future<ResponseModel> deleteById(int id);

  Future<ResponseModel<List<DifficultyModel>>> getAll();
}
