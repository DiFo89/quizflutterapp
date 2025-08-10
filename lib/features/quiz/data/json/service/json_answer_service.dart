import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/model/answer_json_model.dart';

class JsonAnswerService {
  final String _path;

  JsonAnswerService(this._path);

  Future<ResponseModel<List<AnswerJsonModel>>> getAll() async {
    final ResponseModel<List<AnswerJsonModel>> response =
        ResponseModel<List<AnswerJsonModel>>();
    try {
      final String data = await rootBundle.loadString(_path);
      response.data = AnswerJsonModel.fromDataList(
        json.decode(data)['answers'],
      );
    } catch (error) {
      response.errorMessage = error.toString();
      log(response.errorMessage!);
      log(error.toString());
    }
    return response;
  }
}
