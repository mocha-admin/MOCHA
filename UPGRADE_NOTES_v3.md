# Upgrade Pack v3
## 포함 내용
- 전역 에러 리포팅: `core/errors/error_reporter.dart`
- 부트스트랩: `core/bootstrap/app_bootstrap.dart` (`main()`에서 사용)
- 오버레이 토스트: `core/widgets/app_toast.dart` (SnackBar 대체/보완)
- Result 유틸: `core/result.dart`
- 리뷰 레이어화: Repository + UseCase
  - `data/repositories/review_repository.dart`
  - `domain/usecases/fetch_my_reviews_usecase.dart`
  - `domain/usecases/delete_review_usecase.dart`
- 화면 패치:
  - `screens/mypage/my_reviews_page.dart` → UseCase/Toast/Reporter 적용
  - `screens/admin/admin_feedback_list_screen.dart` → Toast/Reporter 적용
  - `screens/store_subscribe_page.dart` → Toast 적용

## 통합 방법
1) `main.dart`에서 초기화:
```dart
import 'package:your_app/core/bootstrap/app_bootstrap.dart';
import 'package:flutter/material.dart';
import 'app.dart'; // 기존 앱 엔트리

void main() async {
  await bootstrap(() async {
    runApp(const App());
  });
}
```

2) Firestore 보안 규칙에서 `app_errors` 쓰기 허용(운영 대상에 맞게 제한 권장).
3) 토스트 사용법: `AppToast.show(context, '메시지')`
4) 리뷰 화면 이미 UseCase로 전환됨. 다른 화면도 같은 패턴으로 확장 가능.
