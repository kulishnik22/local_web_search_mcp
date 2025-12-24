import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dart_mcp/server.dart';
import 'package:local_web_search_mcp/controller/controller.dart';
import 'package:local_web_search_mcp/data/model/config.dart';
import 'package:local_web_search_mcp/data/model/page_content.dart';
import 'package:local_web_search_mcp/service/config_service/config_service.dart';
import 'package:local_web_search_mcp/service/content_service/content_service.dart';

class ScrapeCleanController extends Controller{
  ScrapeCleanController({
    required this.contentService, 
    required this.configService
  });
  final ContentService contentService;
  final ConfigService configService;
  
  @override
  Tool get tool => Tool(
    name: 'ScrapeClean',
    description: 'A tool to scrape a single web page for its filtered, summarized, readable content. '
                 'Prefer this tool over the Scrape tool whenever possible. '
                 'Returns output in Markdown format.',
    inputSchema: Schema.object(
      properties: {
        'url': Schema.string(
          description: 'The URL of the web page to scrape'
        ),
        'target_information': Schema.string(
          description: 'Include multiple specific pieces of information within the page to search for, separated by commas. '
                       'Be as detailed as possible and include as much information as you can to help the content filtering process. ',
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
      if(request.arguments!['target_information'] case final String targetInformation){
        return _fetchCleanContent(url, targetInformation, progressNotifier);
      }
    }
    return CallToolResult(
      content: [
        TextContent(text: 'No valid URL or target information provided'),
      ],
      isError: true,
    );
  }

  Future<CallToolResult> _fetchCleanContent(
    String url, 
    String targetInformation, 
    ProgressNotifier? progressNotifier
  ) async {
    try {
      Config config = await configService.loadConfig();
      PageContent results = await contentService.fetchAndCleanContent(
        url, 
        targetInformation: targetInformation,
        notifyProgress: progressNotifier, 
        config: config,
      );
      return CallToolResult(
        content: [
          TextContent(
            text: jsonEncode(results.toJson())
          ),
        ]
      );
    } catch (cause, stackTrace) {
      stderr.writeln('Error in ScrapeCleanController: $cause\n$stackTrace');
      return CallToolResult(
        content: [
          TextContent(text: 'Error occurred while fetching content or loading config.json'),
        ],
        isError: true,
      );
    }
  }
  
}