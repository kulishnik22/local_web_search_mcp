
import 'package:local_web_search_mcp/data/model/page_content.dart';

abstract class ContentRepository {
  Future<PageContent> fetchContent(String url);
}
