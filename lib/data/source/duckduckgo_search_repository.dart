//!AI GENERATED CODE

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:local_web_search_mcp/data/model/search_result.dart';
import 'package:local_web_search_mcp/data/model/search_results_page.dart';
import 'package:local_web_search_mcp/service/search_service/search_repository.dart';

class DuckDuckGoSearchRepository implements SearchRepository {
  static const String _userAgent =
      'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36';

  static final RegExp _titlePattern = RegExp(
    r'<a[^>]*class="[^"]*result__a[^"]*"[^>]*href="([^"]+)"[^>]*>(.*?)</a>',
    caseSensitive: false,
    dotAll: true,
  );

  static final RegExp _snippetPattern = RegExp(
    r'<[^>]*class="[^"]*result__snippet[^"]*"[^>]*>(.*?)</[^>]+>',
    caseSensitive: false,
    dotAll: true,
  );

  @override
  Future<SearchResultsPage> searchWeb(String query) async {
    Uri uri = Uri.https(
      'duckduckgo.com',
      '/html/',
      <String, String>{
        'q': query,
        'ia': 'web',
      },
    );

    http.Response response = await http.get(
      uri,
      headers: <String, String>{
        'User-Agent': _userAgent,
      },
    ).timeout(const Duration(seconds: 10));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'DuckDuckGo search failed with status ${response.statusCode}',
        uri: uri,
      );
    }

    String body = utf8.decode(response.bodyBytes, allowMalformed: true);
    List<SearchResult> results = _parseResults(body);

    return SearchResultsPage(
      query: query,
      results: results,
    );
  }

  List<SearchResult> _parseResults(String html) {
    List<SearchResult> results = [];
    List<RegExpMatch> matches = _titlePattern.allMatches(html).toList();

    for (int i = 0; i < matches.length; i++) {
      RegExpMatch match = matches[i];
      int snippetSearchEnd =
          i + 1 < matches.length ? matches[i + 1].start : html.length;

      String snippetRegion =
          html.substring(match.end, snippetSearchEnd);
      RegExpMatch? snippetMatch =
          _snippetPattern.firstMatch(snippetRegion);

      String titleHtml = match.group(2) ?? '';
      String snippetHtml = snippetMatch?.group(1) ?? '';
      String url = _extractUrl(match.group(1) ?? '');

      String title = _cleanText(titleHtml);
      String snippet = _cleanText(snippetHtml);

      if (title.isEmpty || url.isEmpty) {
        continue;
      }

      results.add(
        SearchResult(
          title: title,
          url: url,
          snippet: snippet,
        ),
      );
    }

    return results;
  }

  String _extractUrl(String href) {
    try {
      Uri uri = Uri.parse(href);
      String? redirected = uri.queryParameters['uddg'];
      if (redirected != null && redirected.isNotEmpty) {
        return Uri.decodeComponent(redirected);
      }

      if (href.startsWith('//')) {
        return 'https:$href';
      }

      if (!uri.hasScheme && href.isNotEmpty && href.startsWith('/')) {
        return 'https://duckduckgo.com$href';
      }

      return href;
    } catch (_) {
      return href;
    }
  }

  String _cleanText(String html) {
    String withoutTags = html.replaceAll(RegExp(r'<[^>]+>'), ' ');
    String unescaped = _unescapeHtml(withoutTags);
    return unescaped.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  String _unescapeHtml(String text) {
    return text
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&#x27;', "'")
        .replaceAll('&apos;', "'")
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&hellip;', '...')
        .replaceAll('&ndash;', '-');
  }
}
