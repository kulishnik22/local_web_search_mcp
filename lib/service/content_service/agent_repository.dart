import 'package:local_web_search_mcp/data/model/agent/chat_completion_request.dart';
import 'package:local_web_search_mcp/data/model/agent/chat_completion_response.dart';

abstract interface class AgentRepository {
  Future<ChatCompletionResponse> completion(
    ChatCompletionRequest request,
    String url,
  );
}