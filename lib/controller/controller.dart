import 'dart:async';

import 'package:dart_mcp/server.dart';

typedef ProgressNotifier = void Function(
  num progress, 
  num total, 
  String message
);

abstract class Controller {
  Tool get tool;

  FutureOr<CallToolResult> call(
    CallToolRequest request, [
    ProgressNotifier? progressNotifier
  ]);
}