import 'package:flutter/material.dart';

class DialogUtil {
  static Future<void> showUpgradeDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('업그레이드 필요'),
        content: const Text('이 기능을 사용하려면 구독이 필요합니다.'),

        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }
}
