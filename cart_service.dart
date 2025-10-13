import 'package:cloud_firestore/cloud_firestore.dart';

class CartService {
  static CollectionReference<Map<String, dynamic>> _col(String uid) =>
      FirebaseFirestore.instance
          .collection('carts')
          .doc(uid)
          .collection('items');
  static Future<void> add(
    String uid,
    String productId, {
    int qty = 1,
    int price = 0,
    String? title,
  }) async {
    final ref = _col(uid).doc(productId);
    await FirebaseFirestore.instance.runTransaction((t) async {
      final snap = await t.get(ref);
      final now = (snap.data()?['qty'] ?? 0) as int;
      t.set(ref, {
        'productId': productId,
        'qty': now + qty,
        'price': price,
        'title': title,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    });
  }
}
