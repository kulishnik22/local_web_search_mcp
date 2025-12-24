import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:local_web_search_mcp/data/model/agent/chat_completion_request.dart';
import 'package:local_web_search_mcp/data/model/agent/chat_completion_response.dart';
import 'package:local_web_search_mcp/service/content_service/agent_repository.dart';

class LmStudioAgentRepository implements AgentRepository {
  @override
  Future<ChatCompletionResponse> completion(ChatCompletionRequest request, String url) async {
    Uri uri = Uri.parse(url);
    http.Response response = await http.post(
      uri,
      body: json.encode(request.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'Content fetch failed with status ${response.statusCode}',
        uri: uri,
      );
    }
    return ChatCompletionResponse.fromJson(
      json.decode(
        utf8.decode(response.bodyBytes, allowMalformed: true)
      ) as Map<String, dynamic>
    );
  }
}