import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/models/difficulty_model.dart';
import 'package:quizgameflutterapp/features/difficulty/domain/repository/difficulty_repository.dart';

class DifficultiesStateNotifier extends StateNotifier<List<DifficultyModel>> {
  final DifficultyRepository difficultyRepository;
  DifficultiesStateNotifier({required this.difficultyRepository}) : super([]);
  Future<ResponseModel<List<DifficultyModel>>> loadDifficulties() async {
    final response = await difficultyRepository.getAll();

    state = response.data ?? [];

    return response;
  }

  static final difficultyItemsProvider =
      StateNotifierProvider<DifficultiesStateNotifier, List<DifficultyModel>>((
        ref,
      ) {
        return DifficultiesStateNotifier(
          difficultyRepository: GetIt.I<DifficultyRepository>(),
        );
      });

  static final difficultiesFutureProvider = FutureProvider<void>((ref) async {
    await ref.read(difficultyItemsProvider.notifier).loadDifficulties();
  });
}
