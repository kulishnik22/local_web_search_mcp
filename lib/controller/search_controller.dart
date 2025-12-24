import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dart_mcp/server.dart';
import 'package:local_web_search_mcp/controller/controller.dart';
import 'package:local_web_search_mcp/data/model/search_results_page.dart';
import 'package:local_web_search_mcp/service/search_service/search_service.dart';

class SearchController extends Controller {
  SearchController({required this.searchService});
  final SearchService searchService;

  @override
  Tool get tool => Tool(
    name: 'Search', 
    description: 'A tool to perform search engine queries. '
                 'Returns output in JSON format.',
    inputSchema: Schema.object(
      properties: {
        'query': Schema.string(
          description: 'The text query for search engine'
        ),
      },
    ),
  );

  @override
  FutureOr<CallToolResult> call(
    CallToolRequest request, [
    ProgressNotifier? progressNotifier
  ]) {
    if(request.arguments!['query'] case final String query){
      return _performSearch(query);
    }
    return CallToolResult(
      content: [
        TextContent(text: 'No valid query provided'),
      ],
      isError: true,
    );
  }

  Future<CallToolResult> _performSearch(String query) async {
    try {
      SearchResultsPage results = await searchService.search(query);
      return CallToolResult(
        content: [
          TextContent(
            text: jsonEncode(results.toJson())
          ),
        ]
      );
    } catch (cause, stackTrace) {
      stderr.writeln('Error in SearchController: $cause\n$stackTrace');
      return CallToolResult(
        content: [
          TextContent(text: 'Error occurred while performing search'),
        ],
        isError: true,
      );
    }
  }
  
}