import 'package:flutter/foundation.dart';

class Throttler {
  Throttler(this.duration);

  final Duration duration;

  final Stopwatch _sinceLastRun = Stopwatch();

  void run(VoidCallback action) {
    if (_sinceLastRun.isRunning && _sinceLastRun.elapsed < duration) return;
    _sinceLastRun
      ..reset()
      ..start();
    action();
  }
}
