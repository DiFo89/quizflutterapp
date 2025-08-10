import 'package:get_it/get_it.dart';
import 'package:quizgameflutterapp/core/data/json/json_user_util.dart';
import 'package:quizgameflutterapp/core/data/mapper/user_mapper.dart';
import 'package:quizgameflutterapp/core/domain/models/db_helpers/db_helper.dart';
import 'package:quizgameflutterapp/core/domain/models/db_helpers/sqlite_database_helper.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';
import 'package:quizgameflutterapp/core/domain/repositories/user_repository.dart';
import 'package:quizgameflutterapp/features/category/data/json/json_category_util.dart';
import 'package:quizgameflutterapp/features/category/data/mapper/category_mapper.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';
import 'package:quizgameflutterapp/features/category/domain/repository/category_repository.dart';
import 'package:quizgameflutterapp/features/difficulty/data/json/json_difficulty_util.dart';
import 'package:quizgameflutterapp/features/difficulty/data/mapper/difficulty_mapper.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/repository/difficulty_repository.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/json_answer_util.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/json_question_util.dart';
import 'package:quizgameflutterapp/features/quiz/data/mapper/answer_mapper.dart';
import 'package:quizgameflutterapp/features/quiz/data/mapper/question_mapper.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/repository/answer_repository.dart';
import 'package:quizgameflutterapp/features/quiz/domain/repository/question_repository.dart';
import 'package:quizgameflutterapp/features/scores/domain/repository/score_repository.dart';

import '../response_model.dart';

class DbManager {
  static final DbManager _singleton = DbManager._internal();
  factory DbManager() {
    return _singleton;
  }
  DbManager._internal();

  late final DbHelper dbHelper;

  Future<void> init() async {
    dbHelper = Sqlite3DatabaseHelper();
  }

  Future<void> createTables() async {
    GetIt.I<UserRepository>().initTable();
    GetIt.I<CategoryRepository>().initTable();
    GetIt.I<DifficultyRepository>().initTable();
    GetIt.I<QuestionRepository>().initTable();
    GetIt.I<AnswerRepository>().initTable();
    GetIt.I<ScoreRepository>().initTable();
  }

  Future<void> checkEmptyTables() async {
    final ResponseModel<List<UserModel>> users =
        await GetIt.I<UserRepository>().getAll();
    if (users.data == null || users.data!.isEmpty) {
      final ResponseModel<List<UserModel>> defUsers =
          await GetIt.I<JsonUserUtil>().getAllUsers();
      GetIt.I<UserRepository>().createMany(
        UserMapper.logicListToNewModels(defUsers.data ?? []),
      );
    }

    final ResponseModel<List<CategoryModel>> categories =
        await GetIt.I<CategoryRepository>().getAll();
    if (categories.data == null || categories.data!.isEmpty) {
      final ResponseModel<List<CategoryModel>> defCategories =
          await GetIt.I<JsonCategoryUtil>().getAll();
      GetIt.I<CategoryRepository>().createMany(
        CategoryMapper.logicListToNewModels(defCategories.data ?? []),
      );
    }

    final ResponseModel<List<DifficultyModel>> diffs =
        await GetIt.I<DifficultyRepository>().getAll();
    if (diffs.data == null || diffs.data!.isEmpty) {
      final ResponseModel<List<DifficultyModel>> defDiffs =
          await GetIt.I<JsonDifficultyUtil>().getAll();
      GetIt.I<DifficultyRepository>().createMany(
        DifficultyMapper.logicListToNewModels(defDiffs.data ?? []),
      );
    }

    final ResponseModel<List<QuestionModel>> questions =
        await GetIt.I<QuestionRepository>().getAll();
    if (questions.data == null || questions.data!.isEmpty) {
      final ResponseModel<List<QuestionModel>> defDiffs =
          await GetIt.I<JsonQuestionUtil>().getAll();
      GetIt.I<QuestionRepository>().createMany(
        QuestionMapper.logicListToNewModels(defDiffs.data ?? []),
      );
    }

    final ResponseModel<List<AnswerModel>> answers =
        await GetIt.I<AnswerRepository>().getAll();
    if (answers.data == null || answers.data!.isEmpty) {
      final ResponseModel<List<AnswerModel>> defDiffs =
          await GetIt.I<JsonAnswerUtil>().getAll();
      GetIt.I<AnswerRepository>().createMany(
        AnswerMapper.logicListToNewModels(defDiffs.data ?? []),
      );
    }
  }
}
