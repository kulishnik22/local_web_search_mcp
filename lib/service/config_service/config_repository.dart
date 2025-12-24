import 'package:local_web_search_mcp/data/model/config.dart';

abstract interface class ConfigRepository {
  Future<Config?> loadConfig();

  Future<void> saveConfig(Config config);
}