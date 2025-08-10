import 'package:quizgameflutterapp/features/scores/data/json/model/score_json_model.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/models/score_data_model.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/request/new_score_model.dart';
import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';

class ScoreMapper {
  static ScoreModel? toLogicModel(ScoreDataModel? scoreModel) {
    if (scoreModel == null) {
      return null;
    }
    return ScoreModel(
      id: scoreModel.id,
      userId: scoreModel.userId,
      score: scoreModel.score,
      date: DateTime.parse(scoreModel.date),
    );
  }

  static ScoreDataModel toDataModel(ScoreModel scoreModel) {
    return ScoreDataModel(
      id: scoreModel.id,
      userId: scoreModel.userId,
      score: scoreModel.score,
      date: scoreModel.date.toString(),
    );
  }

  static ScoreModel fromJsonToLogic(ScoreJsonModel scoreModel) {
    return ScoreModel(
      id: scoreModel.id,
      userId: scoreModel.userId,
      score: scoreModel.score,
      date: scoreModel.date,
    );
  }

  static NewScoreModel logicToNewModel(ScoreModel scoreModel) {
    return NewScoreModel(
      score: scoreModel.score,
      date: scoreModel.date,
      userId: scoreModel.userId,
    );
  }

  static List<NewScoreModel> logicListToNewModels(
    List<ScoreModel> scoreModels,
  ) {
    return scoreModels.map((el) => logicToNewModel(el)).toList();
  }

  static List<ScoreModel>? fromDataListToLogic(List<ScoreDataModel>? data) {
    if (data == null) {
      return null;
    }
    return data.map((el) => ScoreMapper.toLogicModel(el)!).toList();
  }
}
