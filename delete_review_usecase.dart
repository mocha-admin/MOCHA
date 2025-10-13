import '../../data/repositories/review_repository.dart';

class DeleteReviewUseCase {
  DeleteReviewUseCase(this._repo);
  final ReviewRepository _repo;

  Future<void> call(String id) => _repo.deleteReview(id);
}
