import 'package:flutter/material.dart';

class NoticeDetailPage extends StatelessWidget {
  const NoticeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('공지사항 상세')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text('공지사항 상세 내용'),
      ),
    );
  }
}
