import 'package:local_web_search_mcp/data/model/agent/message.dart';
import 'package:local_web_search_mcp/util/list_util.dart';

class ChatCompletionRequest {
  ChatCompletionRequest({
    required this.model,
    required this.messages,
    this.temperature,
    this.maxTokens,
  });

  factory ChatCompletionRequest.fromJson(Map<String, dynamic> json) {
    return ChatCompletionRequest(
      model: json['model'] as String,
      messages: ListUtil.fromJson(Message.fromJson, 'messages')(json),
      temperature: (json['temperature'] as num?)?.toDouble(),
      maxTokens: json['max_tokens'] as int?,
    );
  }

  final String model;
  final List<Message> messages;
  final double? temperature;
  final int? maxTokens;

  Map<String, dynamic> toJson() => {
    'model': model,
    'messages': messages.map((message) => message.toJson()).toList(),
    if (temperature != null) 'temperature': temperature,
    if (maxTokens != null) 'max_tokens': maxTokens,
  };
}