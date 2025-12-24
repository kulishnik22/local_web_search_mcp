import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:local_web_search_mcp/data/model/page_content.dart';
import 'package:local_web_search_mcp/service/content_service/content_repository.dart';
import 'package:local_web_search_mcp/util/html_cleaner.dart';

class HttpContentRepository implements ContentRepository {

  @override
  Future<PageContent> fetchContent(String url) async {
    Uri uri = Uri.parse(url);
    http.Response response = await http.get(uri)
      .timeout(const Duration(seconds: 30));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'Content fetch failed with status ${response.statusCode}',
        uri: uri,
      );
    }
    String rawBody = utf8.decode(response.bodyBytes, allowMalformed: true);
    String cleaned = extractReadableContent(rawBody, uri);
    return PageContent(
      url: url,
      content: cleaned,
    );
  }
}
