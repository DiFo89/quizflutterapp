import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/mapper/question_mapper.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/models/answer_data_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_question_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/services/sqlite3_answer_service.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';

import 'services/sqlite3_question_service.dart';

class Sqlite3QuestionUtil {
  final Sqlite3QuestionService _service;
  final Sqlite3AnswerService _answerService;

  Sqlite3QuestionUtil(this._service, this._answerService);

  Future<ResponseModel<List<QuestionModel>>> getAll() async {
    final response = await _service.getAll();
    final response2 = await _answerService.getAll();
    List<AnswerDataModel> answers = response2.data ?? [];
    return response.clone(
      data:
          response.data?.map((el) {
            return QuestionMapper.toLogicModel(
              el,
              answers.where((an) => an.questionId == el.id).toList(),
            );
          }).toList(),
    );
  }

  Future<ResponseModel> createOne(NewQuestionModel question) async {
    return await _service.createOne(question);
  }

  Future<ResponseModel> createMany(List<NewQuestionModel> questions) async {
    return await _service.createMany(questions);
  }

  Future<ResponseModel> delById(int id) async {
    return await _service.delById(id);
  }

  Future<ResponseModel> update(QuestionModel question) async {
    return await _service.update(question);
  }

  Future<ResponseModel> initTable() async {
    return await _service.initTable();
  }
}
