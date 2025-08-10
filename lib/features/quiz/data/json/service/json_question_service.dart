import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/model/question_json_model.dart';

class JsonQuestionService {
  final String _path;

  JsonQuestionService(this._path);

  Future<ResponseModel<List<QuestionJsonModel>>> getAll() async {
    final ResponseModel<List<QuestionJsonModel>> response =
        ResponseModel<List<QuestionJsonModel>>();
    try {
      final String data = await rootBundle.loadString(_path);
      response.data = QuestionJsonModel.fromDataList(
        json.decode(data)['questions'],
      );
    } catch (error) {
      response.errorMessage = error.toString();
      log(response.errorMessage!);
      log(error.toString());
    }
    return response;
  }
}
