import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:quizgameflutterapp/features/scores/data/sqlite/request/new_score_model.dart';
import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';
import 'package:quizgameflutterapp/features/scores/domain/repository/score_repository.dart';

import '../../../../core/domain/models/response_model.dart';

class ScoresStateNotifier extends StateNotifier<List<ScoreModel>> {
  final ScoreRepository scoreRepository;
  ScoresStateNotifier({required this.scoreRepository}) : super([]);
  Future<ResponseModel<List<ScoreModel>>> loadScores() async {
    final response = await scoreRepository.getAll();

    state = response.data ?? [];

    return response;
  }

  Future<ResponseModel> addScore(NewScoreModel score) async {
    final response = await scoreRepository.createOne(score);
    if (response.data != null) {
      state.add(response.data!);
      state = [...state];
    }
    return response;
  }

  static final scoreItemsProvider =
      StateNotifierProvider<ScoresStateNotifier, List<ScoreModel>>((ref) {
        return ScoresStateNotifier(scoreRepository: GetIt.I<ScoreRepository>());
      });

  static final scoresFutureProvider = FutureProvider<void>((ref) async {
    await ref.read(scoreItemsProvider.notifier).loadScores();
  });
}
