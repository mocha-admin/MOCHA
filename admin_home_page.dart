// lib/admin/admin_home_page.dart
import 'package:flutter/material.dart';
import 'orders_queue_page.dart';
import 'users_page.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});
  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tc = TabController(length: 2, vsync: this);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('관리자')),
      body: Column(
        children: [
          TabBar(
            controller: _tc,
            tabs: const [
              Tab(text: '주문/환불'),
              Tab(text: '사용자'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tc,
              children: const [OrdersQueuePage(), UsersPage()],
            ),
          ),
        ],
      ),
    );
  }
}
