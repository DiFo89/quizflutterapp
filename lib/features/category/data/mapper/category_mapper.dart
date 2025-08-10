import 'package:quizgameflutterapp/features/category/data/json/model/category_json_model.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/models/category_data_model.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/request/new_category_model.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';

class CategoryMapper {
  static CategoryModel toLogicModel(CategoryDataModel categoryModel) {
    return CategoryModel(
      id: categoryModel.id,
      name: categoryModel.name,
      description: categoryModel.description,
    );
  }

  static CategoryDataModel toDataModel(CategoryModel categoryModel) {
    return CategoryDataModel(
      id: categoryModel.id,
      name: categoryModel.name,
      description: categoryModel.description,
    );
  }

  static CategoryModel fromJsonToLogic(CategoryJsonModel category) {
    return CategoryModel(
      id: category.id,
      name: category.name,
      description: category.description,
    );
  }

  static NewCategoryModel logicToNewModel(CategoryModel categoryModel) {
    return NewCategoryModel(
      name: categoryModel.name,
      description: categoryModel.description,
      id: categoryModel.id,
    );
  }

  static List<NewCategoryModel> logicListToNewModels(
    List<CategoryModel> categories,
  ) {
    return categories.map((el) => logicToNewModel(el)).toList();
  }
}
