import 'package:flutter/foundation.dart';
import 'dart:developer' as dev;

class AppLogger {
  static void log(String message) {
    if (kDebugMode) {
      dev.log(message);
    }
  }

  static void logError(
    String message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    if (kDebugMode) {
      log('ERROR: $message');
      if (error != null) {
        dev.log('Error details: $error');
      }
      if (stackTrace != null) {
        dev.log('Stack trace: $stackTrace');
      }
    }
  }

  static void logInfo(String message) {
    if (kDebugMode) {
      dev.log('INFO: $message');
    }
  }

  static void logWarning(String message) {
    if (kDebugMode) {
      dev.log('WARNING: $message');
    }
  }

  static void logDebug(String message) {
    if (kDebugMode) {
      dev.log('DEBUG: $message');
    }
  }
}
