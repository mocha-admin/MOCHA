import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class ErrorReporter {
  ErrorReporter._();
  static final ErrorReporter instance = ErrorReporter._();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> report(Object error, StackTrace stack, {String? route}) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      await _db.collection('app_errors').add({
        'message': error.toString(),
        'stack': stack.toString(),
        'route': route,
        'uid': uid,
        'kIsWeb': kIsWeb,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (_) {}
  }

  void init() {
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.dumpErrorToConsole(details);
      unawaited(
        instance.report(details.exception, details.stack ?? StackTrace.current),
      );
    };
  }

  Future<T> runGuarded<T>(Future<T> Function() body) {
    return runZoned<Future<T>>(
      () async => await body(),
      zoneSpecification: ZoneSpecification(
        handleUncaughtError:
            (self, parent, zone, Object error, StackTrace stack) {
              unawaited(instance.report(error, stack));
            },
      ),
    );
  }
}
