// ignore_for_file: implicit_call_tearoffs

import 'package:dart_mcp/server.dart';
import 'package:local_web_search_mcp/controller/controller.dart';

base class LocalWebSearchMcp extends MCPServer with ToolsSupport {
  LocalWebSearchMcp(
    super.channel, {
    required List<Controller> controllers,
  }) : super.fromStreamChannel(
    implementation: Implementation(
      name: 'Local MCP server for internet browsing tools',
      version: '0.1.0',
    ),
    instructions: 'Just list and call the tools :D',
  ) {
    for(var controller in controllers){
      registerTool(
        controller.tool, 
        (request) => controller(
          request, 
          _progressNotifier(request.meta?.progressToken),
        ),
      );
    }
  }

  ProgressNotifier? _progressNotifier(ProgressToken? progressToken) {
    if(progressToken == null) {
      return null;
    }
    return (num progress, num total, String message) {
      notifyProgress(
        ProgressNotification(
          progressToken: progressToken, 
          progress: progress, 
          total: total,
          message: message,
        ),
      );
    };
  }


}
