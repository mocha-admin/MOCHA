// lib/admin/notice/admin_notice_screen.dart
import 'package:flutter/material.dart';
import '../../services/auth_service.dart'; // notice/ 에서 services/ 는 두 단계 위

class AdminNoticeScreen extends StatelessWidget {
  const AdminNoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isAdmin = AuthService.instance.isAdminUser; // ✅ 괄호 제거

    return Scaffold(
      appBar: AppBar(title: const Text('공지 관리')),
      body: Center(child: Text(isAdmin ? '공지 생성/수정 가능' : '권한이 없습니다')),
    );
  }
}
