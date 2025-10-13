# Stage 1 (100%) — Fixed & Simplified
## 포함
- 경량 다국어(i18n) ko/ja/en: `core/l10n/app_localizations.dart`
- 스플래시/리뷰/어드민 피드백에 l10n과 로딩/빈상태/에러 가드 적용
- 안전한 라우트 호출 헬퍼: `core/route/route_guard.dart` (내부 반사 제거, try-catch)

## 적용 방법
1) `MaterialApp`에 로케일 등록
```dart
return MaterialApp(
  localizationsDelegates: const [AppLocalizationsDelegate()],
  supportedLocales: const [Locale('ko'), Locale('ja'), Locale('en')],
  // ...
);
```
2) 기존 화면에서 문자열은 필요 시 다음처럼 사용
```dart
final t = AppLocalizations.of(context);
Text(t.t('loading'));
```
3) 라우팅은 기존처럼 `context.go('/home')` 사용. 필요 시
```dart
import 'package:your_app/core/route/route_guard.dart';
safeGo(context, '/home');
```
