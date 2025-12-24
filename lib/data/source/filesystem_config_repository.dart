import 'dart:convert';
import 'dart:io';
import 'dart:vmservice_io';

import 'package:local_web_search_mcp/data/model/config.dart';
import 'package:local_web_search_mcp/service/config_service/config_repository.dart';

class FilesystemConfigRepository implements ConfigRepository {

  FilesystemConfigRepository() : 
    _currentWorkingDirectory = File(Platform.resolvedExecutable)
      .parent
      .path;

  final String _currentWorkingDirectory;
  final String _configFileName = 'config.json';

  File get _configFile => File(
    joinPathComponents(
      _currentWorkingDirectory, 
      _configFileName,
    ),
  );

  @override
  Future<Config?> loadConfig() async {
    if(!await _configFile.exists()){
      return null;
    }
    String content = await _configFile.readAsString();
    Map<String, dynamic> json = jsonDecode(content);
    return Config.fromJson(json);
  }

  @override
  Future<void> saveConfig(Config config) async {
    String content = jsonEncode(config.toJson());
    await _configFile.writeAsString(content);
  }
}