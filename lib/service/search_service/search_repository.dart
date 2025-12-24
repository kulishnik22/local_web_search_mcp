import 'package:local_web_search_mcp/data/model/search_results_page.dart';

abstract class SearchRepository {
  Future<SearchResultsPage> searchWeb(String query);
}
