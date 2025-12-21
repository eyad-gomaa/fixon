import 'package:flutter/foundation.dart';
import 'dart:developer' as developer;

/// A simple logger utility for the app
/// Provides different log levels and only logs in debug mode
class Logger {
  static const String _tag = 'FIXON';

  /// Log debug messages (only in debug mode)
  static void debug(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('🐛 [$logTag] $message');
    }
  }

  /// Log info messages (only in debug mode)
  static void info(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('ℹ️ [$logTag] $message');
    }
  }

  /// Log warning messages (only in debug mode)
  static void warning(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('⚠️ [$logTag] $message');
    }
  }

  /// Log error messages (only in debug mode)
  static void error(
    String message, [
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('❌ [$logTag] $message');
      if (error != null) {
        developer.log('❌ [$logTag] Error: $error');
      }
      if (stackTrace != null) {
        developer.log('❌ [$logTag] StackTrace: $stackTrace');
      }
    }
  }

  /// Log success messages (only in debug mode)
  static void success(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('✅ [$logTag] $message');
    }
  }

  /// Log network requests (only in debug mode)
  static void network(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('🌐 [$logTag] $message');
    }
  }

  /// Log authentication related messages (only in debug mode)
  static void auth(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('🔐 [$logTag] $message');
    }
  }

  /// Log database operations (only in debug mode)
  static void database(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('💾 [$logTag] $message');
    }
  }

  /// Log UI related messages (only in debug mode)
  static void ui(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('🎨 [$logTag] $message');
    }
  }

  /// Log API calls (only in debug mode)
  static void api(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('📡 [$logTag] $message');
    }
  }

  /// Log Pusher/WebSocket related messages (only in debug mode)
  static void pusher(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('🔌 [$logTag] $message');
    }
  }

  /// Log Firebase/Notifications related messages (only in debug mode)
  static void firebase(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag != null ? '$_tag-$tag' : _tag;
      developer.log('🔥 [$logTag] $message');
    }
  }
}
