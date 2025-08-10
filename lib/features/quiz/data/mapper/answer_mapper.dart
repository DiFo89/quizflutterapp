import 'package:quizgameflutterapp/features/quiz/data/json/model/answer_json_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/models/answer_data_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';

class AnswerMapper {
  static AnswerModel toLogicModel(AnswerDataModel model) {
    return AnswerModel(
      id: model.id,
      questionId: model.questionId,
      text: model.text,
      isRight: model.isRight == 1 ? true : false,
    );
  }

  static AnswerDataModel toDataModel(AnswerModel model) {
    return AnswerDataModel(
      id: model.id,
      questionId: model.questionId,
      text: model.text,
      isRight: model.isRight ? 1 : 0,
    );
  }

  static AnswerModel fromJsonToLogic(AnswerJsonModel model) {
    return AnswerModel(
      id: model.id,
      questionId: model.questionId,
      text: model.text,
      isRight: model.isRight,
    );
  }

  static NewAnswerModel logicToNewModel(AnswerModel model) {
    return NewAnswerModel(
      questionId: model.questionId,
      text: model.text,
      isRight: model.isRight,
      id: model.id,
    );
  }

  static List<NewAnswerModel> logicListToNewModels(List<AnswerModel> models) {
    return models.map((el) => logicToNewModel(el)).toList();
  }

  static List<AnswerModel> dataListToLogicModels(List<AnswerDataModel> models) {
    return models.map((el) => toLogicModel(el)).toList();
  }

  static List<AnswerModel> fromJsonListToLogicModel(
    List<AnswerJsonModel> models,
  ) {
    return models.map((el) => fromJsonToLogic(el)).toList();
  }
}
