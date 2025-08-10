import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/difficulty/data/json/model/difficulty_json_model.dart';

class JsonDifficultyService {
  final String _path;

  JsonDifficultyService(this._path);

  Future<ResponseModel<List<DifficultyJsonModel>>> getAll() async {
    final ResponseModel<List<DifficultyJsonModel>> response =
        ResponseModel<List<DifficultyJsonModel>>();
    try {
      final String data = await rootBundle.loadString(_path);
      response.data = DifficultyJsonModel.fromDataList(
        json.decode(data)['difficulties'],
      );
    } catch (error) {
      response.errorMessage = error.toString();
      log(response.errorMessage!);
      log(error.toString());
    }
    return response;
  }
}
