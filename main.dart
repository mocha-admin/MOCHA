import 'package:flutter/material.dart';
import 'dart:io';
import 'core/services/auth_controller.dart' as local_auth;
import 'utils/network_helper.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'dart:async';
// Windows가 아니면 Firebase 관련 import 및 초기화
// ignore: uri_does_not_exist
import 'package:firebase_core/firebase_core.dart'
    if (dart.library.io) 'stub_firebase_core.dart';
// ignore: uri_does_not_exist
import 'firebase_options.dart'
    if (dart.library.io) 'stub_firebase_options.dart';

/// Firebase 초기화를 재시도 로직과 함께 수행
Future<void> _initializeFirebaseWithRetry({int maxRetries = 3}) async {
  if (Platform.isWindows) {
    debugPrint('⚠️ Windows에서는 Firebase 초기화가 무시됩니다.');
    return;
  }
  for (int i = 0; i < maxRetries; i++) {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
          .timeout(const Duration(seconds: 30));
      debugPrint('✅ Firebase 초기화 성공 (시도 ${i + 1}/$maxRetries)');
      return; // 성공하면 return
    } catch (e) {
      debugPrint('❌ Firebase 초기화 시도 ${i + 1}/$maxRetries 실패: $e');
      if (i == maxRetries - 1) {
        debugPrint('⚠️ Firebase 초기화 최종 실패. 오프라인 모드로 계속 진행합니다.');
        // 마지막 시도에서도 실패하면 앱을 중단하지 않고 오프라인 모드로 계속 진행하도록 변경
        return;
      }
      await Future.delayed(Duration(seconds: (i + 1) * 2)); // 점진적 지연
    }
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    // 테스트 환경 등에서 .env 파일이 없을 때 무시
    print("Warning: .env 파일을 찾을 수 없습니다. (${e.toString()})");
  }
  if (!Platform.isWindows) {
    await _initializeFirebaseWithRetry();
  } else {
    debugPrint("⚠️ Windows에서는 Firebase 초기화가 무시됩니다.");
  }
  runApp(const ProviderScope(child: MochaApp()));
  // 초기화는 runApp 이후 Future로 처리
  Future(() async {
    NetworkHelper.setupHttpOverrides();
    await local_auth.AuthController.instance.init();
  });
}
