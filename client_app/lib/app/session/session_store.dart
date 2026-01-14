import 'package:client_app/app/session/session_model.dart';

abstract class SessionStorage {
  Future<SessionModel?> read();
  Future<void> writeToken(Tokens token);
  Future<void> clear();
  Future<void> userSkippedOnboarding();
}
