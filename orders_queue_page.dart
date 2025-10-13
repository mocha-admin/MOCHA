// lib/admin/orders_queue_page.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class OrdersQueuePage extends StatelessWidget {
  const OrdersQueuePage({super.key});

  @override
  Widget build(BuildContext context) {
    final q = FirebaseFirestore.instance
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .limit(100);
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: q.snapshots(),
      builder: (_, snap) {
        if (!snap.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final docs = snap.data!.docs;
        if (docs.isEmpty) return const Center(child: Text('최근 주문이 없습니다.'));
        return ListView.separated(
          itemCount: docs.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final d = docs[i];
            final m = d.data();
            return ListTile(
              title: Text(
                '${m['status']} • ${(m['items'] as List?)?.length ?? 0}개',
              ),
              subtitle: Text(
                'buyer=${m['buyerUid']}  sellers=${(m['sellerUids'] ?? []).join(',')}',
              ),
              trailing: Text(
                (m['createdAt'] as Timestamp?)
                        ?.toDate()
                        .toLocal()
                        .toString()
                        .substring(0, 16) ??
                    '',
              ),
            );
          },
        );
      },
    );
  }
}
