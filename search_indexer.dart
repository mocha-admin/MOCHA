// lib/core/search/search_indexer.dart
// Static utilities for text normalization and tokenization that match
// existing call sites like `SearchIndexer.normalize(...)`.

/// SearchIndexer provides static helpers used by search_service.dart.
class SearchIndexer {
  /// Normalize text: trim, lowercase, collapse whitespaces,
  /// strip control chars & common punctuation noise. Keeps Korean characters.
  static String normalize(String input) {
    if (input.isEmpty) return input;
    // Remove control characters
    final cleaned = input
        .replaceAll(RegExp(r'[\u0000-\u001F\u007F]'), ' ')
        // Normalize various quotes/dashes to spaces
        .replaceAll(RegExp(r'[“”‘’`´–—‑]'), ' ')
        // Collapse punctuation that isn't alphanumeric or Korean
        .replaceAll(
          RegExp(r'[^0-9a-zA-Z\u1100-\u11FF\u3130-\u318F\uAC00-\uD7AF\s]+'),
          ' ',
        )
        .toLowerCase();
    // Collapse multiple spaces
    return cleaned.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Split into tokens separated by spaces after normalization.
  static List<String> tokens(String input) {
    final norm = normalize(input);
    if (norm.isEmpty) return const [];
    return norm.split(' ').where((t) => t.isNotEmpty).toList(growable: false);
  }

  /// Return character n-grams for search-as-you-type. Default 2..5
  static List<String> ngrams(String input, {int min = 2, int max = 5}) {
    final norm = normalize(input);
    if (norm.isEmpty) return const [];
    final buf = <String>[];
    for (final token in tokens(norm)) {
      final runes = token.runes.toList();
      for (var n = min; n <= max; n++) {
        if (runes.length < n) continue;
        for (var i = 0; i <= runes.length - n; i++) {
          buf.add(String.fromCharCodes(runes.sublist(i, i + n)));
        }
      }
    }
    return buf;
  }
}
