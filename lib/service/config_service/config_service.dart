import 'package:local_web_search_mcp/data/model/config.dart';
import 'package:local_web_search_mcp/service/config_service/config_repository.dart';

class ConfigService {
  ConfigService({required this.configRepository});

  final ConfigRepository configRepository;

  Future<Config> loadConfig() async {
    Config? config = await configRepository.loadConfig();
    if(config == null) {
      Config standard = Config.standard();
      await configRepository.saveConfig(standard);
      return standard;
    }
    return config;
  }
}