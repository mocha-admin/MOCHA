import 'package:flutter/material.dart';

class AdminSubscriptionsPage extends StatelessWidget {
  const AdminSubscriptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const rows = [
      {'email': 'user1@example.com', 'plan': '무료', 'expires': '—'},
      {'email': 'partner@example.com', 'plan': '프리미엄', 'expires': '2025-09-01'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('구독 현황')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: rows.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final r = rows[i];
          return ListTile(
            title: Text(r['email'] as String),
            subtitle: Text('플랜: ${r['plan']} · 만료: ${r['expires']}'),
          );
        },
      ),
    );
  }
}
