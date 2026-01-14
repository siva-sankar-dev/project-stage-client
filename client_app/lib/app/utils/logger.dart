// ------------------------------------------------------------ //
//  logger.dart
//
//  Created by Siva Sankar on 2026-01-13.
// ------------------------------------------------------------ //


import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

/// Singleton instance of Talker
final talker = Talker(settings: TalkerSettings(enabled: kDebugMode));

/// Log levels compatible with custom logger
enum LogLevel { info, warning, error, success, debug }

abstract class Logger {
  static void _log(String message, LogLevel level, {String? name}) {
    if (!kDebugMode) return;

    switch (level) {
      case LogLevel.info:
        talker.info(message);
        break;
      case LogLevel.warning:
        talker.warning(message);
        break;
      case LogLevel.error:
        talker.error(message);
        break;
      case LogLevel.success:
        talker.info(message);
        break;
      case LogLevel.debug:
        talker.debug(message);
        break;
    }
  }

  static void info(String message, {String? name}) =>
      _log(message, LogLevel.info, name: name);

  static void warn(String message, {String? name}) =>
      _log(message, LogLevel.warning, name: name);

  static void error(String message, {String? name}) =>
      _log(message, LogLevel.error, name: name);

  static void success(String message, {String? name}) =>
      _log(message, LogLevel.success, name: name);

  static void debug(String message, {String? name}) =>
      _log(message, LogLevel.debug, name: name);
}
