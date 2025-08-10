import 'package:quizgameflutterapp/features/quiz/data/json/model/answer_json_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/model/question_json_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/mapper/answer_mapper.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/models/answer_data_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/models/question_data_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_question_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';

class QuestionMapper {
  static QuestionModel toLogicModel(
    QuestionDataModel model,
    List<AnswerDataModel> answers,
  ) {
    return QuestionModel(
      id: model.id,
      categoryId: model.categoryId,
      difficultyId: model.difficultyId,
      text: model.text,
      answers: AnswerMapper.dataListToLogicModels(answers),
    );
  }

  static QuestionDataModel toDataModel(QuestionModel model) {
    return QuestionDataModel(
      id: model.id,
      categoryId: model.categoryId,
      difficultyId: model.difficultyId,
      text: model.text,
    );
  }

  static QuestionModel fromJsonToLogic(
    QuestionJsonModel model,
    List<AnswerJsonModel> answers,
  ) {
    return QuestionModel(
      id: model.id,
      categoryId: model.categoryId,
      difficultyId: model.difficultyId,
      text: model.text,
      answers: AnswerMapper.fromJsonListToLogicModel(answers),
    );
  }

  static NewQuestionModel logicToNewModel(QuestionModel model) {
    return NewQuestionModel(
      categoryId: model.categoryId,
      difficultyId: model.difficultyId,
      text: model.text,
      id: model.id,
    );
  }

  static List<NewQuestionModel> logicListToNewModels(
    List<QuestionModel> models,
  ) {
    return models.map((el) => logicToNewModel(el)).toList();
  }
}
