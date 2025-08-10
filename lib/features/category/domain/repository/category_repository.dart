import 'package:quizgameflutterapp/features/category/data/sqlite/request/new_category_model.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';

import '../../../../core/domain/models/response_model.dart';

abstract class CategoryRepository {
  Future<ResponseModel> initTable();

  Future<ResponseModel> createOne(NewCategoryModel catogory);
  Future<ResponseModel> createMany(List<NewCategoryModel> catogories);
  Future<ResponseModel> update(CategoryModel catogory);
  Future<ResponseModel> deleteById(int id);

  Future<ResponseModel<List<CategoryModel>>> getAll();
}
