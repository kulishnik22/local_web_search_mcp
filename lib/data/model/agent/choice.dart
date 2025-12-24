import 'package:local_web_search_mcp/data/model/agent/message.dart';

class Choice {
  Choice({
    required this.index,
    required this.message,
    required this.logprobs,
    required this.finishReason,
  });

  factory Choice.fromJson(Map<String, dynamic> json) {
    return Choice(
      index: json['index'] as int,
      message: Message.fromJson(json['message'] as Map<String, dynamic>),
      logprobs: json['logprobs'],
      finishReason: json['finish_reason'] as String,
    );
  }

  final int index;
  final Message message;
  final dynamic logprobs;
  final String finishReason;
}