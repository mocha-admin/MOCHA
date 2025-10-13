import 'package:flutter/material.dart';

class AdminStatsPage extends StatelessWidget {
  const AdminStatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('운영 통계')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(title: Text('일간 활성 사용자'), trailing: Text('—')),
          Divider(),
          ListTile(title: Text('주간 신규 가입자'), trailing: Text('—')),
          Divider(),
          ListTile(title: Text('신고 처리율'), trailing: Text('—')),
        ],
      ),
    );
  }
}
