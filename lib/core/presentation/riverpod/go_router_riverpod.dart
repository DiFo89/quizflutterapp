import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/selected_user_state_notifier.dart';

class GoRouterRiverpod extends StateNotifier<void> {
  static final goRouterRiverpodProvider =
      StateNotifierProvider<GoRouterRiverpod, void>((ref) {
        return GoRouterRiverpod(ref);
      });
  final Ref ref;
  GoRouterRiverpod(this.ref) : super(null) {
    _init();
  }
  final StreamController<void> _streamController = StreamController.broadcast();
  @override
  Stream<void> get stream => _streamController.stream;
  void _init() {
    ref.listen(SelectedUserStateNotifier.isLoginProvider, (_, __) {
      _streamController.add(null);
    });
    //ref.listen(settingsProvider, (_, __) => state = null);
  }
}
