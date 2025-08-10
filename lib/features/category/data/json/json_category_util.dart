import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/category/data/json/service/json_category_service.dart';
import 'package:quizgameflutterapp/features/category/data/mapper/category_mapper.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';

class JsonCategoryUtil {
  final JsonCategoryService _service;
  JsonCategoryUtil(this._service);

  Future<ResponseModel<List<CategoryModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data:
          response.data
              ?.map((el) => CategoryMapper.fromJsonToLogic(el))
              .toList(),
    );
  }
}
