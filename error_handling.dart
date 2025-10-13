import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class ErrorHandler {
  static Future<void> runWithCatcher(Future<void> Function() mainApp) async {
    await SentryFlutter.init(
      (options) {
        options.dsn = 'YOUR_SENTRY_DSN';
        options.tracesSampleRate = 1.0;
      },
      appRunner: () =>
          runZonedGuarded<Future<void>>(mainApp, (error, stack) async {
            await Sentry.captureException(error, stackTrace: stack);
            debugPrint('자동 에러 감지 및 Sentry 전송: $error');
          }),
    );
    FlutterError.onError = (FlutterErrorDetails details) async {
      FlutterError.presentError(details);
      await Sentry.captureException(
        details.exception,
        stackTrace: details.stack,
      );
    };
  }
}
