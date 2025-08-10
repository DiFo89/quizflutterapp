import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/service/json_answer_service.dart';
import 'package:quizgameflutterapp/features/quiz/data/mapper/answer_mapper.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';

class JsonAnswerUtil {
  final JsonAnswerService _service;

  JsonAnswerUtil(this._service);

  Future<ResponseModel<List<AnswerModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data:
          response.data?.map((el) => AnswerMapper.fromJsonToLogic(el)).toList(),
    );
  }
}
