import 'package:local_web_search_mcp/data/model/agent/choice.dart';
import 'package:local_web_search_mcp/util/list_util.dart';

class ChatCompletionResponse {
  ChatCompletionResponse({
    required this.id,
    required this.object,
    required this.created,
    required this.model,
    required this.choices,
  });

  factory ChatCompletionResponse.fromJson(Map<String, dynamic> json) {
    return ChatCompletionResponse(
      id: json['id'] as String?,
      object: json['object'] as String,
      created: json['created'] as int,
      model: json['model'] as String,
      choices: ListUtil.fromJson(Choice.fromJson, 'choices')(json),
    );
  }

  final String? id;
  final String object;
  final int created;
  final String model;
  final List<Choice> choices;
}