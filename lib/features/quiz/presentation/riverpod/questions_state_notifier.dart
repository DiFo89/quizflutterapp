import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:quizgameflutterapp/features/category/domain/models/category_model.dart';
import 'package:quizgameflutterapp/features/category/presentation/riverpod/categories_state_notifier.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/presentation/riverpod/difficulties_state_notifier.dart';
import 'package:quizgameflutterapp/features/quiz/domain/models/question_model.dart';
import 'package:quizgameflutterapp/features/quiz/domain/repository/question_repository.dart';

import '../../../../core/domain/models/response_model.dart';

class QuestionsStateNotifier extends StateNotifier<List<QuestionModel>> {
  final QuestionRepository questionRepository;
  QuestionsStateNotifier({required this.questionRepository}) : super([]);
  Future<ResponseModel<List<QuestionModel>>> loadQuestions() async {
    final response = await questionRepository.getAll();

    state = response.data ?? [];

    return response;
  }

  static final questionItemsProvider =
      StateNotifierProvider<QuestionsStateNotifier, List<QuestionModel>>((ref) {
        return QuestionsStateNotifier(
          questionRepository: GetIt.I<QuestionRepository>(),
        );
      });

  static final questionsFutureProvider = FutureProvider<void>((ref) async {
    await ref.read(questionItemsProvider.notifier).loadQuestions();
  });

  static final questionWithRelationsFutureProvider = FutureProvider<void>((
    ref,
  ) async {
    final List<DifficultyModel> diffs = ref.read(
      DifficultiesStateNotifier.difficultyItemsProvider,
    );
    final List<CategoryModel> categories = ref.read(
      CategoriesStateNotifier.categoryItemsProvider,
    );
    if (diffs.isEmpty) {
      await ref
          .read(DifficultiesStateNotifier.difficultyItemsProvider.notifier)
          .loadDifficulties();
    }
    if (categories.isEmpty) {
      await ref
          .read(CategoriesStateNotifier.categoryItemsProvider.notifier)
          .loadCategories();
    }
    await ref.read(questionItemsProvider.notifier).loadQuestions();
  });
}
