import 'search_result.dart';

class SearchResultsPage {
  const SearchResultsPage({
    required this.query,
    required this.results,
  });

  final String query;
  final List<SearchResult> results;

  Map<String, Object> toJson() {
    return {
      'query': query,
      'results': results.map((SearchResult result) => result.toJson()).toList(),
    };
  }
}
