import 'package:local_web_search_mcp/data/model/search_results_page.dart';

import 'search_repository.dart';

class SearchService {
  SearchService({required this.searchRepository});

  final SearchRepository searchRepository;

  Future<SearchResultsPage> search(String query) {
    return searchRepository.searchWeb(query);
  }
}
