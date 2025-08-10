import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import '../model/category_json_model.dart';

class JsonCategoryService {
  final String _path;

  JsonCategoryService(this._path);

  Future<ResponseModel<List<CategoryJsonModel>>> getAll() async {
    final ResponseModel<List<CategoryJsonModel>> response =
        ResponseModel<List<CategoryJsonModel>>();
    try {
      final String data = await rootBundle.loadString(_path);
      response.data = CategoryJsonModel.fromDataList(
        json.decode(data)['categories'],
      );
    } catch (error) {
      response.errorMessage = error.toString();
      log(response.errorMessage!);
      log(error.toString());
    }
    return response;
  }
}
