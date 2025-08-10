import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/difficulty/data/mapper/difficulty_mapper.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';

import 'service/json_difficulty_service.dart';

class JsonDifficultyUtil {
  final JsonDifficultyService _service;
  JsonDifficultyUtil(this._service);

  Future<ResponseModel<List<DifficultyModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data:
          response.data
              ?.map((el) => DifficultyMapper.fromJsonToLogic(el))
              .toList(),
    );
  }
}
