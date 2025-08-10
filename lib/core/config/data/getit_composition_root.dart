import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:quizgameflutterapp/core/config/data/data_store.dart';
import 'package:quizgameflutterapp/core/data/json/json_user_util.dart';
import 'package:quizgameflutterapp/core/data/json/service/json_user_service.dart';
import 'package:quizgameflutterapp/core/data/repository/sqlite3_user_repository.dart';
import 'package:quizgameflutterapp/core/data/sqlite/services/sqlite3_user_service.dart';
import 'package:quizgameflutterapp/core/data/sqlite/sqlite3_user_util.dart';
import 'package:quizgameflutterapp/core/domain/models/db_helpers/db_helper.dart';
import 'package:quizgameflutterapp/core/domain/repositories/user_repository.dart';
import 'package:quizgameflutterapp/features/category/data/json/json_category_util.dart';
import 'package:quizgameflutterapp/features/category/data/json/service/json_category_service.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/services/sqlite3_category_service.dart';
import 'package:quizgameflutterapp/features/category/data/sqlite/sqlite3_category_util.dart';
import 'package:quizgameflutterapp/features/difficulty/data/json/json_difficulty_util.dart';
import 'package:quizgameflutterapp/features/difficulty/data/json/service/json_difficulty_service.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/json_answer_util.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/json_question_util.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/service/json_answer_service.dart';
import 'package:quizgameflutterapp/features/quiz/data/json/service/json_question_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../../features/category/data/repository/sqlite3_category_repository.dart';
import '../../../features/category/domain/repository/category_repository.dart';
import '../../../features/difficulty/data/repository/sqlite3_difficulty_repository.dart';
import '../../../features/difficulty/data/sqlite/services/sqlite3_difficulty_service.dart';
import '../../../features/difficulty/data/sqlite/sqlite3_difficulty_util.dart';
import '../../../features/difficulty/domain/repository/difficulty_repository.dart';
import '../../../features/quiz/data/repository/sqlite3_answer_repository.dart';
import '../../../features/quiz/data/repository/sqlite3_question_repository.dart';
import '../../../features/quiz/data/sqlite/services/sqlite3_answer_service.dart';
import '../../../features/quiz/data/sqlite/services/sqlite3_question_service.dart';
import '../../../features/quiz/data/sqlite/sqlite3_answer_util.dart';
import '../../../features/quiz/data/sqlite/sqlite3_question_util.dart';
import '../../../features/quiz/domain/repository/answer_repository.dart';
import '../../../features/quiz/domain/repository/question_repository.dart';
import '../../../features/scores/data/repository/sqlite3_score_repository.dart';
import '../../../features/scores/data/sqlite/services/sqlite3_score_service.dart';
import '../../../features/scores/data/sqlite/sqlite3_score_util.dart';
import '../../../features/scores/domain/repository/score_repository.dart';

class GetitCompositionRoot {
  final ProviderContainer container;
  final GetIt _getIt;
  final DbHelper dbHelper;
  GetitCompositionRoot({required this.container, required this.dbHelper})
    : _getIt = GetIt.instance;

  Future<void> init() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    _getIt.registerSingleton<SharedPreferences>(
      sharedPreferences,
      signalsReady: true,
    );
    final dynamic dbObject = await dbHelper.getObject();
    //users
    _getIt.registerSingleton<Sqlite3UserService>(
      Sqlite3UserService(dbObject as Database),
    );
    _getIt.registerSingleton<Sqlite3UserUtil>(
      Sqlite3UserUtil(_getIt<Sqlite3UserService>()),
    );
    _getIt.registerSingleton<UserRepository>(
      Sqlite3UserRepository(_getIt<Sqlite3UserUtil>()),
    );
    //categories
    _getIt.registerSingleton<Sqlite3CategoryService>(
      Sqlite3CategoryService(dbObject),
    );
    _getIt.registerSingleton<Sqlite3CategoryUtil>(
      Sqlite3CategoryUtil(_getIt<Sqlite3CategoryService>()),
    );
    _getIt.registerSingleton<CategoryRepository>(
      Sqlite3CategoryRepository(_getIt<Sqlite3CategoryUtil>()),
    );
    //difficulties
    _getIt.registerSingleton<Sqlite3DifficultyService>(
      Sqlite3DifficultyService(dbObject),
    );
    _getIt.registerSingleton<Sqlite3DifficultyUtil>(
      Sqlite3DifficultyUtil(_getIt<Sqlite3DifficultyService>()),
    );
    _getIt.registerSingleton<DifficultyRepository>(
      Sqlite3DifficultyRepository(_getIt<Sqlite3DifficultyUtil>()),
    );
    //answers
    _getIt.registerSingleton<Sqlite3AnswerService>(
      Sqlite3AnswerService(dbObject),
    );
    _getIt.registerSingleton<Sqlite3AnswerUtil>(
      Sqlite3AnswerUtil(_getIt<Sqlite3AnswerService>()),
    );
    _getIt.registerSingleton<AnswerRepository>(
      Sqlite3AnswerRepository(_getIt<Sqlite3AnswerUtil>()),
    );
    //questions
    _getIt.registerSingleton<Sqlite3QuestionService>(
      Sqlite3QuestionService(dbObject),
    );
    _getIt.registerSingleton<Sqlite3QuestionUtil>(
      Sqlite3QuestionUtil(
        _getIt<Sqlite3QuestionService>(),
        _getIt<Sqlite3AnswerService>(),
      ),
    );
    _getIt.registerSingleton<QuestionRepository>(
      Sqlite3QuestionRepository(_getIt<Sqlite3QuestionUtil>()),
    );

    //scores
    _getIt.registerSingleton<Sqlite3ScoreService>(
      Sqlite3ScoreService(dbObject),
    );
    _getIt.registerSingleton<Sqlite3ScoreUtil>(
      Sqlite3ScoreUtil(_getIt<Sqlite3ScoreService>()),
    );
    _getIt.registerSingleton<ScoreRepository>(
      Sqlite3ScoreRepository(_getIt<Sqlite3ScoreUtil>()),
    );
    //JSON utils
    _getIt.registerSingleton<JsonUserService>(
      JsonUserService(DataStore.userDefaultsPath),
    );
    _getIt.registerSingleton<JsonUserUtil>(
      JsonUserUtil(_getIt<JsonUserService>()),
    );
    _getIt.registerSingleton<JsonCategoryService>(
      JsonCategoryService(DataStore.categoriesDefaultsPath),
    );
    _getIt.registerSingleton<JsonCategoryUtil>(
      JsonCategoryUtil(_getIt<JsonCategoryService>()),
    );
    _getIt.registerSingleton<JsonDifficultyService>(
      JsonDifficultyService(DataStore.difficultiesDefaultsPath),
    );
    _getIt.registerSingleton<JsonDifficultyUtil>(
      JsonDifficultyUtil(_getIt<JsonDifficultyService>()),
    );
    _getIt.registerSingleton<JsonQuestionService>(
      JsonQuestionService(DataStore.questionsDefaultsPath),
    );
    _getIt.registerSingleton<JsonAnswerService>(
      JsonAnswerService(DataStore.answersDefaultsPath),
    );
    _getIt.registerSingleton<JsonQuestionUtil>(
      JsonQuestionUtil(
        _getIt<JsonQuestionService>(),
        _getIt<JsonAnswerService>(),
      ),
    );
    _getIt.registerSingleton<JsonAnswerUtil>(
      JsonAnswerUtil(_getIt<JsonAnswerService>()),
    );

    //_getIt.registerSingleton<Database>(Database());
  }
}
