# Upgrade Pack v2
## What's new
- Firestore 무한스크롤 컴포넌트 `PagedListView` (startAfterDocument 기반)
- 통합 알림 `Notify.ok/err`, 날짜 포맷터 `TimeFmt.dt`
- 공통 Empty 위젯
- MarketList 검색 + 디바운스 + 페이징
- AdminFeedbackList 페이징 적용
- FavoritesPage 페이징 적용

## Firestore index
- Market 검색은 `orderBy('name') + startAt/endAt`를 사용합니다.
  필요한 경우 콘솔에서 `name` 단일 필드 인덱스를 생성하세요.
