import 'package:client_app/app/utils/logger.dart';

class Failure {
  final String message;
  final Object? cause;

  Failure(this.message, {this.cause}) {
    _log();
  }

  void _log() {
    // Replace with your Logger implementation
    if (cause != null) {
      Logger.error(cause.toString());
    } else {
      Logger.error(message);
    }
  }

  @override
  String toString() {
    if (cause != null) {
      return '$message | Cause: $cause';
    }
    return message;
  }
}
