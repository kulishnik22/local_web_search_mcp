import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dart_mcp/server.dart';
import 'package:local_web_search_mcp/controller/controller.dart';
import 'package:local_web_search_mcp/data/model/page_content.dart';
import 'package:local_web_search_mcp/service/content_service/content_service.dart';

class ScrapeController extends Controller{
  ScrapeController({required this.contentService});
  final ContentService contentService;
  @override
  Tool get tool => Tool(
    name: 'Scrape',
    description: 'A tool to scrape a single web page for its readable content excluding html tags. '
                 'Use in case the ScrapeClean tool is unavailable or fails. Scrape tool is fallback only.'
                 'Returns output in Markdown format.',
    inputSchema: Schema.object(
      properties: {
        'url': Schema.string(
          description: 'The URL of the web page to scrape'
        ),
      },
    ),
  );

  @override
  FutureOr<CallToolResult> call(
    CallToolRequest request, [
    ProgressNotifier? progressNotifier
  ]) {
    if(request.arguments!['url'] case final String url){
      return _fetchContent(url);
    }
    return CallToolResult(
      content: [
        TextContent(text: 'No valid URL provided'),
      ],
      isError: true,
    );
  }

  Future<CallToolResult> _fetchContent(String url) async {
    try {
      PageContent results = await contentService.fetchContent(url);
      return CallToolResult(
        content: [
          TextContent(
            text: jsonEncode(results.toJson())
          ),
        ]
      );
    } catch (cause, stackTrace) {
      stderr.writeln('Error in ScrapeController: $cause\n$stackTrace');
      return CallToolResult(
        content: [
          TextContent(text: 'Error occurred while fetching content'),
        ],
        isError: true,
      );
    }
  }
  
}