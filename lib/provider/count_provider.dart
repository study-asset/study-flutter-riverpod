import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final countProvider = StateNotifierProvider<CountStateNotifier, CountState>((
  ref,
) {
  return CountStateNotifier(ref);
});

class CountStateNotifier extends StateNotifier<CountState> {
  CountStateNotifier(this.ref) : super(CountState());

  final Ref ref;

  void increase() {
    final next = state.count + 1;
    state = state.copyWith(count: next);
  }

  void decrease() {
    final prev = state.count - 1;

    if (prev >= 0) {
      state = state.copyWith(count: prev);
    }
  }
}

class CountState {
  CountState({this.count = 0});

  final int count;

  CountState copyWith({int? count}) {
    return CountState(count: count ?? this.count);
  }
}
