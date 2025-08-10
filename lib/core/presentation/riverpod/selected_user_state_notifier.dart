import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/config/data/data_store.dart';
import 'package:quizgameflutterapp/core/domain/models/user_model.dart';

class SelectedUserStateNotifier extends StateNotifier<UserModel?> {
  SelectedUserStateNotifier() : super(null);

  void setUser(UserModel model) {
    state = model;
  }

  void accrueExperience(int exp) {
    if (state == null) {
      return;
    }
    state = state!.clone(experience: state!.experience + exp);
  }

  void clearUser() {
    state = null;
  }

  static final selectedUserProvider =
      StateNotifierProvider<SelectedUserStateNotifier, UserModel?>((ref) {
        return SelectedUserStateNotifier();
      });

  static final isLoginProvider = Provider<bool>((ref) {
    final UserModel? model = ref.watch(selectedUserProvider);
    return model != null;
  });

  static final currentLevelProvider = Provider<int>((ref) {
    final int exp = ref.watch(
      SelectedUserStateNotifier.selectedUserProvider.select(
        (el) => el?.experience ?? 0,
      ),
    );
    final int baseExp = DataStore.firstLevelExp;

    int lvl = 0;
    double temp = baseExp.toDouble();
    double expCnt = exp.toDouble();
    while (expCnt - temp >= 0) {
      expCnt -= temp;
      temp = temp * 1.25;
      lvl++;
    }
    return lvl;
  });

  static final currentLvlPregressProvider = Provider<double>((ref) {
    final int exp = ref.watch(
      SelectedUserStateNotifier.selectedUserProvider.select(
        (el) => el?.experience ?? 0,
      ),
    );
    final int baseExp = DataStore.firstLevelExp;

    double temp = baseExp.toDouble();
    double expCnt = exp.toDouble();
    while (true) {
      if (expCnt - temp < 0) {
        break;
      }
      expCnt -= temp;
      temp = temp * 1.25;
    }
    double progress = expCnt;
    double needExp = temp;
    return 1 / needExp * progress;
  });
}
