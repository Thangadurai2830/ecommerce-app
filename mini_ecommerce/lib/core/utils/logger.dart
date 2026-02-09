import 'package:flutter/foundation.dart';

/// Simple logging utility (respects debug/release).
void appLog(String message, [Object? error, StackTrace? stackTrace]) {
  if (kDebugMode) {
    // ignore: avoid_print
    print('[$message] ${error ?? ''}');
    if (stackTrace != null) {
      // ignore: avoid_print
      print(stackTrace);
    }
  }
}
