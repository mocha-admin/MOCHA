// lib/admin/users_page.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final q = FirebaseFirestore.instance
        .collection('users')
        .orderBy('createdAt', descending: true)
        .limit(200);
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: q.snapshots(),
      builder: (_, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final docs = snap.data!.docs;
        if (docs.isEmpty) return const Center(child: Text('사용자가 없습니다.'));
        return ListView.separated(
          itemCount: docs.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final d = docs[i];
            final m = d.data();
            return ListTile(
              title: Text(m['email'] ?? d.id),
              subtitle: Text('role: ${m['role'] ?? 'user'}'),
              trailing: PopupMenuButton<String>(
                onSelected: (v) =>
                    d.reference.set({'role': v}, SetOptions(merge: true)),
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'user', child: Text('user')),
                  PopupMenuItem(value: 'seller', child: Text('seller')),
                  PopupMenuItem(value: 'admin', child: Text('admin')),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
