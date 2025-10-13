import 'package:cloud_firestore/cloud_firestore.dart';

class SubscriptionsService {
  SubscriptionsService._();
  static final instance = SubscriptionsService._();

  final _db = FirebaseFirestore.instance;

  /// 현재 유저가 판매자 구독 활성화 상태인지 여부
  Future<bool> isActive(String? uid) async {
    if (uid == null) return false;
    final snap = await _db.collection('users').doc(uid).get();
    final data = snap.data();
    if (data == null) return false;
    // 프로젝트 스키마에 맞춰 조정: 'marketPaid' 플래그를 사용
    return (data['marketPaid'] ?? false) == true;
    // 필요시 만료일 체크 로직 추가 가능 (e.g., data['subscriptionExpiresAt'])
  }

  /// 외부결제 이후 활성화 처리
  Future<void> markSellerPaid(String uid) async {
    await _db.collection('users').doc(uid).update({'marketPaid': true});
  }
}
