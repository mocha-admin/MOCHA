import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
// import '../../services/auth_service.dart';

class AdminPushScreen extends StatelessWidget {
  const AdminPushScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final isAdmin = AuthService.instance.isAdminUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Push')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('푸시 전송 준비됨'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                try {
                  await FirebaseMessaging.instance.subscribeToTopic('all');

                  if (!context.mounted) return; // ✅ mounted 체크
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('샘플: 푸시 전송 성공!')),
                  );
                } catch (e) {
                  if (!context.mounted) return; // ✅ mounted 체크
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('푸시 전송 실패: $e')));
                }
              },
              child: const Text('푸시 전송'),
            ),
          ],
        ),
      ),
    );
  }
}
