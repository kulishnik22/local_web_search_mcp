class Message {
  Message({
    required this.role,
    required this.content,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      role: json['role'] as String,
      content: json['content'] as String,
    );
  }

  final String role;
  final String content;

  Map<String, String> toJson() {
    return {
      'role': role,
      'content': content,
    };
  }
}