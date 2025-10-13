import 'package:flutter/material.dart';

class AdminReportsPage extends StatelessWidget {
  const AdminReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const reports = [
      {'id': 'R-001', 'title': '신고 예시 1', 'handled': false},
      {'id': 'R-002', 'title': '신고 예시 2', 'handled': true},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('신고 관리')),
      body: ListView.separated(
        itemCount: reports.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final r = reports[i];
          return ListTile(
            title: Text(r['title'] as String),
            subtitle: Text(r['id'] as String),
            trailing: Icon(
              (r['handled'] as bool) ? Icons.check_circle : Icons.hourglass_top,
            ),
          );
        },
      ),
    );
  }
}
