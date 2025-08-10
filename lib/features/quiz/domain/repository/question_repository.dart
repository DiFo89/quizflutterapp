import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_question_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';

import '../../../../core/domain/models/response_model.dart';

abstract class QuestionRepository {
  Future<ResponseModel> initTable();

  Future<ResponseModel> createOne(NewQuestionModel question);
  Future<ResponseModel> createMany(List<NewQuestionModel> questions);
  Future<ResponseModel> update(QuestionModel question);
  Future<ResponseModel> deleteById(int id);

  Future<ResponseModel<List<QuestionModel>>> getAll();
}
