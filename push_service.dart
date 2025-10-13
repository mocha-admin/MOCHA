import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

/// Lightweight push service shim to avoid compile errors while
/// you wire real messaging. It exposes an `init` method that
/// previous code expects and avoids using [BuildContext] after
/// awaits to silence `use_build_context_synchronously` lints.
class PushService {
  PushService._();
  static final PushService instance = PushService._();

  /// Call once at boot. Safe to call multiple times.
  bool _initialized = false;

  Future<void> init({BuildContext? context}) async {
    if (_initialized) return;
    _initialized = true;

    // Capture UI handles before any await to avoid async-gap lint.
    final messenger = context != null
        ? ScaffoldMessenger.maybeOf(context)
        : null;

    try {
      // FCM 연동: 권한 요청, 토큰 획득, 메시지 리스너 등록
      await FirebaseMessaging.instance.requestPermission();
      final token = await FirebaseMessaging.instance.getToken();
      debugPrint('[PushService] FCM token: $token');
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint(
          '[PushService] FCM message: \\${message.notification?.title}',
        );
        if (messenger != null && message.notification?.body != null) {
          Future.microtask(
            () => messenger.showSnackBar(
              SnackBar(content: Text(message.notification!.body!)),
            ),
          );
        }
      });
      debugPrint('[PushService] initialized');
      if (messenger != null) {
        Future.microtask(
          () => messenger.showSnackBar(
            const SnackBar(content: Text('알림 서비스가 준비되었습니다.')),
          ),
        );
      }
    } catch (e, s) {
      debugPrint('[PushService] init error: $e\n$s');
    }
  }
}
