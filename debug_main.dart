import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/services/auth_controller.dart' as local_auth;

/// 디버그용 간소화된 main 함수 - 401 에러 해결을 위한 버전
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  debugPrint('🚀 Mocha 디버그 앱 시작');

  try {
    // Firebase 초기화 - 단순 버전 (App Check 비활성화)
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    debugPrint('✅ Firebase 초기화 완료');
    
    // 개발 환경에서는 App Check 완전 비활성화
    debugPrint('🔧 Debug 모드: Firebase App Check 비활성화');
    
  } catch (e) {
    debugPrint('❌ Firebase 초기화 실패: $e');
    // Firebase 초기화 실패해도 앱 계속 실행
  }

  try {
    // 커스텀 AuthController 초기화
    await local_auth.AuthController.instance.init();
    debugPrint('✅ 커스텀 AuthController 초기화 완료');
  } catch (e) {
    debugPrint('⚠️ AuthController 초기화 실패: $e');
  }

  // 🧪 개발용 테스트 계정 정보
  debugPrint('');
  debugPrint('🧪 ===== 테스트 계정 정보 =====');
  debugPrint('📧 관리자 계정: dominior77@gmail.com');
  debugPrint('📧 테스트 계정: test@mocha.com / password: 123456');
  debugPrint('📧 사용자 계정: user@mocha.com / password: 123456');
  debugPrint('💡 회원가입으로 새 계정을 생성할 수도 있습니다.');
  debugPrint('🔧 401 에러 해결을 위한 디버그 버전 실행 중');
  debugPrint('🔥 ================================');
  debugPrint('');

  debugPrint('🎯 Mocha 디버그 앱 실행 시작');
  runApp(const DebugMochaApp());
}

class DebugMochaApp extends StatelessWidget {
  const DebugMochaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mocha Debug',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const DebugAuthWrapper(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DebugAuthWrapper extends StatelessWidget {
  const DebugAuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mocha - Debug Mode'),
        backgroundColor: Colors.orange[200],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bug_report, size: 64, color: Colors.orange),
            SizedBox(height: 16),
            Text(
              '디버그 모드',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              '401 인증 오류 해결을 위한 간소화된 버전',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 32),
            Text(
              '테스트 계정:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('test@mocha.com / 123456'),
            Text('dominior77@gmail.com (관리자)'),
          ],
        ),
      ),
    );
  }
}
