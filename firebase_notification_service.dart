import 'package:firebase_messaging/firebase_messaging.dart';

/// 앱 어디서나 재사용할 푸시 서비스
class FirebaseNotificationService {
  FirebaseNotificationService._();
  static final FirebaseNotificationService instance =
      FirebaseNotificationService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// 초기화 + 포그라운드 수신 콜백 등록
  ///
  /// UI에서 BuildContext를 가진 쪽(예: State)에서 'onMessage' 콜백 안에서
  /// 스낵바/네비게이션 등을 처리하면 'use_build_context_synchronously' 경고가 없다.
  Future<void> initialize({
    void Function(RemoteMessage message)? onMessage,
  }) async {
    await _messaging.requestPermission();

    // 포그라운드 메시지 스트림 구독
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (onMessage != null) {
        onMessage(message);
      }
    });
  }

  /// 토큰 가져오기(필요시 사용)
  Future<String?> getToken() => _messaging.getToken();
}
