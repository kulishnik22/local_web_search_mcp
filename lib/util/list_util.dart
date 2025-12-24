class ListUtil {
  ListUtil._();

  static List<T> Function(Map<String, dynamic> json) fromJson<T>(
    T Function(Map<String, dynamic> json) fromJson,
    String key,
  ) {
    return (Map<String, dynamic> json) =>
        (json[key] as List).map((Object? e) => fromJson(e as Map<String, dynamic>)).toList();
  }

  static List<T>? Function(Map<String, dynamic> json) fromJsonNullable<T>(
    T Function(Map<String, dynamic> json) fromJson,
    String key,
  ) {
    return (Map<String, dynamic> json) => json[key] == null
        ? null
        : (json[key] as List)
            .map((Object? e) => fromJson(e as Map<String, dynamic>))
            .toList();
  }
}
