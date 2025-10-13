import 'package:cloud_firestore/cloud_firestore.dart';
import 'search_indexer.dart';

class SearchService {
  const SearchService();

  Query<Map<String, dynamic>> buildQuery({
    required String collection,
    required String queryText,
    int limit = 50,
  }) {
    final db = FirebaseFirestore.instance;
    final norm = SearchIndexer.normalize(queryText);
    final tks = SearchIndexer.tokens(norm);
    final grams = SearchIndexer.ngrams(norm);

    if (norm.length >= 4 && grams.isNotEmpty) {
      return db
          .collection(collection)
          .where('search.ngrams', arrayContains: grams.first)
          .orderBy('createdAt', descending: true)
          .limit(limit);
    } else {
      final top10 = tks.take(10).toList();
      if (top10.isEmpty) {
        return db
            .collection(collection)
            .orderBy('createdAt', descending: true)
            .limit(limit);
      }
      return db
          .collection(collection)
          .where('search.tokens', arrayContainsAny: top10)
          .orderBy('createdAt', descending: true)
          .limit(limit);
    }
  }
}
