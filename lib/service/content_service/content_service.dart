import 'package:local_web_search_mcp/controller/controller.dart';
import 'package:local_web_search_mcp/data/model/agent/chat_completion_request.dart';
import 'package:local_web_search_mcp/data/model/agent/chat_completion_response.dart';
import 'package:local_web_search_mcp/data/model/agent/message.dart';
import 'package:local_web_search_mcp/data/model/config.dart';
import 'package:local_web_search_mcp/data/model/page_content.dart';
import 'package:local_web_search_mcp/service/content_service/agent_repository.dart';
import 'package:local_web_search_mcp/service/content_service/content_repository.dart';

class ContentService {
  ContentService({
    required this.contentRepository,
    required this.agentRepository,
  });

  final ContentRepository contentRepository;
  final AgentRepository agentRepository;


  Future<PageContent> fetchContent(String url) {
    return contentRepository.fetchContent(url);
  }

  Future<PageContent> fetchAndCleanContent(String url, {
    required Config config,
    required String targetInformation,
    ProgressNotifier? notifyProgress,
  }) async {
    notifyProgress?.call(1, 2, 'Fetching content from $url');
    PageContent content = await fetchContent(url);
    notifyProgress?.call(2, 2, 'Content fetched, extracting target information');
    ChatCompletionResponse response = await agentRepository.completion(
      ChatCompletionRequest(
        model: config.model, 
        messages: [
          Message(
            role: 'system', 
            content: 'Within the user provided website, find the target information and present it in markdown format.\n'
                     'Your are only text processing tool, a pure text processing function.\n' 
                     'Your full output format: "Output: <markdown content here>".'
                     'TARGET INFORMATION: {$targetInformation}.\n',
          ),
          Message(
            role: 'user', 
            content: 'URL: ${content.url}; CONTENT: ${content.content}',
          ),
        ],
        temperature: config.temperature,
      ),
      config.lmStudioCompletionsUrl,
    );
    return content.copyWith(
      content: response.choices.first.message.content,
    );
  }
}
