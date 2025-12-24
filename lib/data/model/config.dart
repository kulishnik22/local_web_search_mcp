class Config {
  Config({
    required this.lmStudioCompletionsUrl,
    required this.model,
    this.temperature,
  });

  Config.standard()
      : lmStudioCompletionsUrl = 'http://localhost:1234/v1/chat/completions',
        model = 'liquid/lfm2-1.2b',
        temperature = 0.3;

  factory Config.fromJson(Map<String, dynamic> json) {
    return Config(
      lmStudioCompletionsUrl: json['lm_studio_completions_url'] as String,
      model: json['model'] as String,
      temperature: (json['temperature'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lm_studio_completions_url': lmStudioCompletionsUrl,
      'model': model,
      'system_prompt': '',
      'temperature': temperature,
    };
  }

  final String lmStudioCompletionsUrl;
  final String model;
  final double? temperature;
}