import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:quizgameflutterapp/core/data/sqlite/request/new_user_model.dart';
import 'package:quizgameflutterapp/core/domain/models/response_model.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';
import 'package:quizgameflutterapp/core/domain/repositories/user_repository.dart';
import 'package:quizgameflutterapp/features/scores/domain/models/score_model.dart';
import 'package:quizgameflutterapp/features/scores/presentation/riverpod/scores_state_notifier.dart';

class UsersStateNotifier extends StateNotifier<List<UserModel>> {
  final UserRepository _userRepository;
  UsersStateNotifier({required UserRepository userRepository})
    : _userRepository = userRepository,
      super([]);
  Future<ResponseModel<List<UserModel>>> loadUsers() async {
    final response = await _userRepository.getAll();
    state = response.data ?? [];
    return response;
  }

  Future<ResponseModel<UserModel>> createUser(NewUserModel user) async {
    final response = await _userRepository.createOne(user);
    return response;
  }

  Future<bool> isCorrectPassword(String userName, String password) async {
    final int index = state.indexWhere((el) => el.name == userName);
    if (index == -1) {
      return false;
    }
    return state[index].password == password;
  }

  Future<UserModel?> getUserbyUserName(String userName) async {
    final int index = state.indexWhere((el) => el.name == userName);
    if (index == -1) {
      return null;
    }
    return state[index];
  }

  Future<ResponseModel<UserModel>> updateUser(UserModel user) async {
    final response = await _userRepository.update(user);
    if (response.data != null) {
      int index = state.indexWhere((el) => el.id == response.data!.id);
      if (index != -1) {
        state[index] = response.data!;
        state = [...state];
      }
    }
    return response;
  }

  Future<bool> checkLoginExisting(String userName) async {
    final int index = state.indexWhere((el) => el.name == userName);
    return index != -1;
  }

  static final userItemsProvider =
      StateNotifierProvider<UsersStateNotifier, List<UserModel>>((ref) {
        return UsersStateNotifier(userRepository: GetIt.I<UserRepository>());
      });

  static final usersFutureProvider = FutureProvider<void>((ref) async {
    await ref.read(userItemsProvider.notifier).loadUsers();
  });

  static final usersScoresFutureProvider = FutureProvider<void>((ref) async {
    final List<UserModel> users = ref.read(
      UsersStateNotifier.userItemsProvider,
    );
    final List<ScoreModel> scores = ref.read(
      ScoresStateNotifier.scoreItemsProvider,
    );

    if (users.isEmpty) {
      await ref.read(UsersStateNotifier.userItemsProvider.notifier).loadUsers();
    }
    if (scores.isEmpty) {
      await ref
          .read(ScoresStateNotifier.scoreItemsProvider.notifier)
          .loadScores();
    }
  });
}
