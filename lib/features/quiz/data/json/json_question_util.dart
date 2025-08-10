import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/model/answer_json_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/service/json_answer_service.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/service/json_question_service.dart';
import 'package:quizgameflutterapp/features/quiz/data/mapper/question_mapper.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';

class JsonQuestionUtil {
  final JsonQuestionService _service;
  final JsonAnswerService _service2;
  JsonQuestionUtil(this._service, this._service2);

  Future<ResponseModel<List<QuestionModel>>> getAll() async {
    final response = await _service.getAll();
    final response2 = await _service2.getAll();
    final List<AnswerJsonModel> answers = response2.data ?? [];
    return response.clone(
      data:
          response.data
              ?.map(
                (el) => QuestionMapper.fromJsonToLogic(
                  el,
                  answers.where((an) => an.questionId == el.id).toList(),
                ),
              )
              .toList(),
    );
  }
}
