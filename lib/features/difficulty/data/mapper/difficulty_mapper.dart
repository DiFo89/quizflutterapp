import 'package:quizgameflutterapp/core/extensions/color_extension.dart';
import 'package:quizgameflutterapp/features/difficulty/data/json/model/difficulty_json_model.dart';
import 'package:quizgameflutterapp/features/difficulty/data/sqlite/request/new_difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';

import '../sqlite/models/difficulty_data_model.dart';

class DifficultyMapper {
  static DifficultyModel toLogicModel(DifficultyDataModel model) {
    return DifficultyModel(
      id: model.id,
      name: model.name,
      expScale: model.expScale,
      color: HexColor.fromHex(model.color),
    );
  }

  static DifficultyDataModel toDataModel(DifficultyModel model) {
    return DifficultyDataModel(
      id: model.id,
      name: model.name,
      expScale: model.expScale,
      color: model.color.toHex(),
    );
  }

  static DifficultyModel fromJsonToLogic(DifficultyJsonModel model) {
    return DifficultyModel(
      id: model.id,
      name: model.name,
      expScale: model.expScale,
      color: HexColor.fromHex(model.color),
    );
  }

  static NewDifficultyModel logicToNewModel(DifficultyModel model) {
    return NewDifficultyModel(
      name: model.name,
      expScale: model.expScale,
      color: model.color.toHex(),
      id: model.id,
    );
  }

  static List<NewDifficultyModel> logicListToNewModels(
    List<DifficultyModel> models,
  ) {
    return models.map((el) => logicToNewModel(el)).toList();
  }
}
