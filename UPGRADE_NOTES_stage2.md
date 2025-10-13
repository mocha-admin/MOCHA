# Stage 2 (1000%) — High-Impact Upgrades
## 포함 기능
- **푸시 알림(Firebase Messaging)**: `core/messaging/push_service.dart`
  - iOS 권한 요청, 토큰 저장(`users.fcmToken`), 토픽 구독(`all`)
- **캠페인/공지 모달**: `features/campaign/campaign_modal.dart` + Admin 에디터 페이지
- **Admin 사용자 테이블 CSV 복사**: `admin_user_table_page.dart` (툴바의 "CSV 복사")
- **운영 대시보드**: `ops_dashboard_page.dart` (7일간 이벤트/에러 요약)
- **판매자 결제 샌드박스 플로우**: `seller_paywall_page.dart` (payments 컬렉션 기록)

## Firestore 컬렉션
- `campaigns {title, body, enabled, startAt, createdAt}`
- `app_events {type, payload, uid, createdAt}`
- `app_errors {message, stack, route, uid, createdAt}`
- `payments {uid, amount, currency, status, createdAt, paidAt}`

## 통합 방법
1) **의존성** (메시징)
```yaml
dependencies:
  firebase_messaging: ^14.7.10  # 예시, 프로젝트 버전에 맞게
```
- iOS: APNs 설정, 권한 문자열 Info.plist 추가 필요
- Android: 메시징 기본 설정

2) **앱 시작 시 초기화**
```dart
import 'package:your_app/core/messaging/push_service.dart';
// 로그인 이후 혹은 main() 부트스트랩 이후:
await PushService.instance.init(topics: ['all']);
```

3) **캠페인 모달 표시**
```dart
import 'package:your_app/features/campaign/campaign_modal.dart';
// 홈 진입 직후 등 적절한 타이밍에:
await CampaignModal.showIfAny(context);
```

4) **관리자 라우트 추가**
- `AdminCampaignEditorPage()`
- `AdminUserTablePage()` (CSV 기능 포함)
- `OpsDashboardPage()`

5) **결제 샌드박스**
- `SellerPaywallPage`로 이동 후 `결제 시작 → 성공 처리` 버튼으로 플로우 검증
- 성공 시 `users.marketPaid = true` 업데이트

## 보안 규칙 권장
- `campaigns`: 읽기 공개(선택), 쓰기는 관리자만
- `app_events`: 생성 허용(읽기 제한 가능)
- `app_errors`: 생성 허용(읽기 차단 권장)
- `payments`: 생성/업데이트는 본인만, 읽기는 관리자
