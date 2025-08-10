import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/quiz/data/sqlite/request/new_answer_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';

abstract class AnswerRepository {
  Future<ResponseModel> initTable();

  Future<ResponseModel> createOne(NewAnswerModel question);
  Future<ResponseModel> createMany(List<NewAnswerModel> questions);
  Future<ResponseModel> update(AnswerModel question);
  Future<ResponseModel> deleteById(int id);

  Future<ResponseModel<List<AnswerModel>>> getAll();
}
