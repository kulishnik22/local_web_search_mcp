class PageContent {
  const PageContent({
    required this.url,
    required this.content,
  });

  final String url;
  final String content;

  Map<String, Object> toJson() {
    return {
      'url': url,
      'content': content,
    };
  }

  PageContent copyWith({
    String? url,
    String? content,
  }) {
    return PageContent(
      url: url ?? this.url,
      content: content ?? this.content,
    );
  }
}
