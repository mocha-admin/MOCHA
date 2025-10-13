import 'package:flutter/material.dart';
import '../models/user_tiers.dart';

/// 프리미엄 기능 접근 전 공통 체크
bool ensurePaid(BuildContext context, Customer customer) {
  customer.checkAndUpdateTier(); // 14일 체험 종료 시 자동 전환
  if (customer.canUsePremiumFeature) return true;

  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('프리미엄 전용 기능'),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('이 기능은 유료 고객만 이용할 수 있어요.'),
          SizedBox(height: 8),
          Text('원래 가격: ${Customer.originalPrice}원'),
          Text('할인가: ${Customer.discountedPrice}원'),
        ],
      ),
      actions: [
        TextButton(onPressed: () {}, child: const Text('닫기')),
        ElevatedButton(
          onPressed: () {
            Navigator.of(ctx).pop();

            Navigator.pushNamed(context, '/paywall');
          },
          child: const Text('업그레이드 하기'),
        ),
      ],
    ),
  );

  return false;
}
