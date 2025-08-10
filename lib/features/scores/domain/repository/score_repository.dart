import 'package:quizgameflutterapp/features/scores/data/sqlite/request/new_score_model.dart';
import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';

import '../../../../core/domain/models/response_model.dart';

abstract class ScoreRepository {
  Future<ResponseModel> initTable();

  Future<ResponseModel<ScoreModel>> createOne(NewScoreModel score);
  Future<ResponseModel<List<ScoreModel>>> createMany(
    List<NewScoreModel> scores,
  );
  Future<ResponseModel> update(ScoreModel score);
  Future<ResponseModel> deleteById(int id);

  Future<ResponseModel<List<ScoreModel>>> getAll();
}
