import 'package:flutter/material.dart';

class NoticeListPage extends StatelessWidget {
  const NoticeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    const notices = [
      {'title': '공지 1', 'date': '2025-01-01'},
      {'title': '공지 2', 'date': '2025-03-10'},
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('공지 목록')),
      body: ListView.separated(
        itemCount: notices.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) => ListTile(
          title: Text(notices[i]['title'] as String),
          subtitle: Text(notices[i]['date'] as String),
        ),
      ),
    );
  }
}
