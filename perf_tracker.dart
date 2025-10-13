import 'dart:async';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PerfTracker with WidgetsBindingObserver {
  PerfTracker._();
  static final PerfTracker instance = PerfTracker._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  Timer? _screenTimer;
  String? _currentRoute;

  void init() {
    WidgetsBinding.instance.addObserver(this);
    SchedulerBinding.instance.addTimingsCallback((timings) {
      for (final t in timings) {
        final totalMs = t.totalSpan.inMilliseconds;
        if (totalMs > 16) {
          _db.collection('perf_metrics').add({
            'type': 'frame_jank',
            'route': _currentRoute,
            'totalMs': totalMs,
            'buildMs': t.buildDuration.inMilliseconds,
            'rasterMs': t.rasterDuration.inMilliseconds,
            'ts': FieldValue.serverTimestamp(),
          });
        }
      }
    });
  }

  void startScreen(String route) {
    _currentRoute = route;
    _screenTimer?.cancel();
    _screenTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _db.collection('perf_metrics').add({
        'type': 'screen_time',
        'route': route,
        'tick': 5,
        'ts': FieldValue.serverTimestamp(),
      });
    });
  }

  void endScreen() {
    _screenTimer?.cancel();
    _screenTimer = null;
  }
}
