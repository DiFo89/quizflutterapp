import 'package:quizgameflutterapp/core/extensions/sqlite_extesion.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/request/new_category_model.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../../../core/domain/models/response_model.dart';
import '../models/category_data_model.dart';

class Sqlite3CategoryService {
  final Database _database;

  Sqlite3CategoryService(this._database);

  Future<ResponseModel<List<CategoryDataModel>>> getAll() async {
    final ResponseModel<List<CategoryDataModel>> response =
        ResponseModel<List<CategoryDataModel>>();
    try {
      final request = _database.prepare('''select * from categories''');
      final result = request.select();
      request.dispose();
      List<Map<String, dynamic>> data = result.toMap();
      response.data = CategoryDataModel.fromDataList(data);
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> createOne(NewCategoryModel categoryModel) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into categories(name, description, id) values(?, ?, ?)''',
      );
      request.execute([
        categoryModel.name,
        categoryModel.description,
        categoryModel.id,
      ]);
      response.statusCode = 200;
      request.dispose();
      _database.execute("COMMIT");
    } catch (error) {
      response.errorMessage = error.toString();
      _database.execute('ROLLBACK');
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> createMany(
    List<NewCategoryModel> categoryModels,
  ) async {
    final ResponseModel response = ResponseModel();
    _database.execute('BEGIN TRANSACTION');
    try {
      final request = _database.prepare(
        '''insert into categories(name, description, id) values(?, ?, ?)''',
      );
      for (var usr in categoryModels) {
        request.execute([usr.name, usr.description, usr.id]);
      }
      request.dispose();
      response.statusCode = 200;
      _database.execute("COMMIT");
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
      _database.execute('ROLLBACK');
    }
    return response;
  }

  Future<ResponseModel> delById(int id) async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare(
        '''DELETE FROM categories WHERE id = ?''',
      );
      request.execute([id]);
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> update(CategoryModel categoryModel) async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare(
        '''UPDATE categories Set name = ?, description = ?  WHERE id = ?''',
      );
      request.execute([
        categoryModel.name,
        categoryModel.description,
        categoryModel.id,
      ]);
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }

  Future<ResponseModel> initTable() async {
    final ResponseModel response = ResponseModel();
    try {
      final request = _database.prepare('''
      CREATE TABLE IF NOT EXISTS categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT NOT NULL
      )
    ''');
      request.execute();
      request.dispose();
      response.statusCode = 200;
    } catch (error) {
      response.errorMessage = error.toString();
      response.statusCode = 0;
    }
    return response;
  }
}
