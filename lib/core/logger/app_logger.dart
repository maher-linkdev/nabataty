import 'dart:developer' as dev;

abstract class AppLogger {
  static void debug(String message, {String? tag}) {
    dev.log(message, name: tag ?? 'DEBUG');
  }

  static void info(String message, {String? tag}) {
    dev.log(message, name: tag ?? 'INFO');
  }

  static void warning(String message, {String? tag}) {
    dev.log(message, name: tag ?? 'WARNING');
  }

  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    dev.log(
      message,
      name: 'ERROR',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
