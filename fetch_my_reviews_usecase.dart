import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/repositories/review_repository.dart';

class FetchMyReviewsUseCase {
  FetchMyReviewsUseCase(this._repo);
  final ReviewRepository _repo;

  Stream<QuerySnapshot<Map<String, dynamic>>> call(String uid) {
    return _repo.watchMyReviews(uid);
  }
}
