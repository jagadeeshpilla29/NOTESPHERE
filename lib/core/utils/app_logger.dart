import 'package:flutter/foundation.dart';

class AppLogger {
  static void log(String tag, String message) {
    if (!kDebugMode) return;
    debugPrint('[$tag] $message');
  }
}
