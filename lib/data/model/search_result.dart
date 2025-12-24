class SearchResult {
  const SearchResult({
    required this.title,
    required this.url,
    required this.snippet,
  });

  final String title;
  final String url;
  final String snippet;

  Map<String, String> toJson() {
    return {
      'title': title,
      'url': url,
      'snippet': snippet,
    };
  }
}
