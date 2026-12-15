import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeController extends Notifier<int> {
  @override
  int build() {
    // Initial state (and any setup) goes here.
    return 0;
  }

  void increment() => state++;
  void decrement() {
    if (state > 0) state--;
  }
}
