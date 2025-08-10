import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:quizgameflutterapp/core/data/json/model/user_json_model.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';

class JsonUserService {
  final String _path;

  JsonUserService(this._path);

  Future<ResponseModel<List<UserJsonModel>>> getAllUsers() async {
    final ResponseModel<List<UserJsonModel>> response =
        ResponseModel<List<UserJsonModel>>();
    try {
      final String data = await rootBundle.loadString(_path);
      response.data = UserJsonModel.fromDataList(json.decode(data)['scores']);
    } catch (error) {
      response.errorMessage = error.toString();
      log(response.errorMessage!);
      log(error.toString());
    }
    return response;
  }
}
