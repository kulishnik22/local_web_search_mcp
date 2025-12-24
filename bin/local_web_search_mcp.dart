
import 'dart:io';

import 'package:dart_mcp/stdio.dart';
import 'package:local_web_search_mcp/controller/scrape_clean_controller.dart';
import 'package:local_web_search_mcp/controller/scrape_controller.dart';
import 'package:local_web_search_mcp/controller/search_controller.dart';
import 'package:local_web_search_mcp/data/source/duckduckgo_search_repository.dart';
import 'package:local_web_search_mcp/data/source/filesystem_config_repository.dart';
import 'package:local_web_search_mcp/data/source/http_content_repository.dart';
import 'package:local_web_search_mcp/data/source/lm_studio_agent_repository.dart';
import 'package:local_web_search_mcp/local_web_search_mcp.dart';
import 'package:local_web_search_mcp/service/config_service/config_service.dart';
import 'package:local_web_search_mcp/service/content_service/content_service.dart';
import 'package:local_web_search_mcp/service/search_service/search_service.dart';

void main() {
  SearchService searchService = SearchService(
    searchRepository: DuckDuckGoSearchRepository(),
  );
  ContentService contentService = ContentService(
    contentRepository: HttpContentRepository(),
    agentRepository: LmStudioAgentRepository(),
  );
  ConfigService configService = ConfigService(
    configRepository: FilesystemConfigRepository(),
  );
  LocalWebSearchMcp(
    stdioChannel(input: stdin, output: stdout), 
    controllers: [
      SearchController(
        searchService: searchService,
      ),
      ScrapeController(
        contentService: contentService,
      ),
      ScrapeCleanController(
        contentService: contentService,
        configService: configService,
      ),
    ]
  );
}
