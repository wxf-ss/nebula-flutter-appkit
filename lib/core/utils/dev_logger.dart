import 'package:flutter/foundation.dart';

class DevLogger {
  static final List<String> _logs = <String>[];

  static List<String> get logs => List<String>.unmodifiable(_logs);

  static void log(String message) {
    final String line = '[${DateTime.now().toIso8601String()}] $message';
    _logs.add(line);
    if (_logs.length > 300) {
      _logs.removeAt(0);
    }
    debugPrint(line);
  }

  static void clear() {
    _logs.clear();
  }
}
