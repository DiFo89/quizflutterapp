import 'package:quizgameflutterapp/features/quiz/domain/models/answer_model.dart';

class QuestionModel {
  final int id;
  final String text;
  final List<AnswerModel> answers;
  final int categoryId;
  final int difficultyId;

  QuestionModel({required this.id, required this.text, required this.answers, required this.categoryId, required this.difficultyId});

}