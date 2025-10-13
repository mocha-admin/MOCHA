import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewRepository {
  ReviewRepository(this._db);
  final FirebaseFirestore _db;

  Stream<QuerySnapshot<Map<String, dynamic>>> watchMyReviews(String uid) {
    return _db
        .collection('reviews')
        .where('writerId', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<void> deleteReview(String id) {
    return _db.collection('reviews').doc(id).delete();
  }
}
