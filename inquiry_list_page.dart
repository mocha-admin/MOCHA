// lib/admin/inquiry/inquiry_list_page.dart
import 'package:flutter/material.dart';
import '../../services/auth_service.dart'; // inquiry/ -> services/ 두 단계 위

class InquiryListPage extends StatelessWidget {
  const InquiryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isAdmin = AuthService.instance.isAdminUser; // ✅ 괄호 제거

    return Scaffold(
      appBar: AppBar(title: const Text('문의 목록')),
      body: Center(child: Text(isAdmin ? '문의 리스트 표시' : '권한이 없습니다')),
    );
  }
}
