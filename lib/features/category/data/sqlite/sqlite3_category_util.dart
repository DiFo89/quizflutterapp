import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/category/data/mapper/category_mapper.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/request/new_category_model.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/services/sqlite3_category_service.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';

class Sqlite3CategoryUtil {
  final Sqlite3CategoryService _service;

  Sqlite3CategoryUtil(this._service);

  Future<ResponseModel<List<CategoryModel>>> getAll() async {
    final response = await _service.getAll();
    return response.clone(
      data:
          response.data?.map((el) => CategoryMapper.toLogicModel(el)).toList(),
    );
  }

  Future<ResponseModel> createOne(NewCategoryModel category) async {
    return await _service.createOne(category);
  }

  Future<ResponseModel> createMany(List<NewCategoryModel> categories) async {
    return await _service.createMany(categories);
  }

  Future<ResponseModel> delById(int id) async {
    return await _service.delById(id);
  }

  Future<ResponseModel> update(CategoryModel category) async {
    return await _service.update(category);
  }

  Future<ResponseModel> initTable() async {
    return await _service.initTable();
  }
}
