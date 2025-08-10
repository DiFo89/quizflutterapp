import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/request/new_category_model.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/sqlite3_category_util.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';
import 'package:quizgameflutterapp/features/category/domain/repository/category_repository.dart';

class Sqlite3CategoryRepository implements CategoryRepository {
  final Sqlite3CategoryUtil _util;

  Sqlite3CategoryRepository(this._util);

  @override
  Future<ResponseModel> createMany(List<NewCategoryModel> categories) async {
    return await _util.createMany(categories);
  }

  @override
  Future<ResponseModel> createOne(NewCategoryModel category) async {
    return await _util.createOne(category);
  }

  @override
  Future<ResponseModel> deleteById(int id) async {
    return await _util.delById(id);
  }

  @override
  Future<ResponseModel<List<CategoryModel>>> getAll() async {
    return await _util.getAll();
  }

  @override
  Future<ResponseModel> initTable() async {
    return await _util.initTable();
  }

  @override
  Future<ResponseModel> update(CategoryModel category) async {
    return await _util.update(category);
  }
}
