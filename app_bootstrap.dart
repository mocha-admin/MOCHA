// lib/core/bootstrap/app_bootstrap.dart
import 'dart:async';
import 'package:flutter/widgets.dart';
import '../errors/error_reporter.dart';

/// 앱 시작 시 공통 부트스트랩 로직을 실행한다.
/// [runAppFn] 은 runApp() 을 포함한 앱 시작 함수.
Future<void> bootstrap(FutureOr<void> Function() runAppFn) async {
  // Flutter 바인딩 준비
  WidgetsFlutterBinding.ensureInitialized();

  // 에러 리포터 연결
  ErrorReporter.instance.init();

  // 앱 시작 전체를 가드 영역에서 실행
  await ErrorReporter.instance.runGuarded<void>(() async {
    // FutureOr<void> 를 안전하게 Future 로 승격 (동기 예외도 포착)
    await Future.sync(runAppFn);
  });
}
