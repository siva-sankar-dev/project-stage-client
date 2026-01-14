import 'package:client_app/app/session/session_model.dart';
import 'package:client_app/app/session/session_store.dart';

class SessionManager {
  SessionModel? _session;

  final SessionStorage storage;

  SessionManager(this.storage);

  /// Fast access (memory)
  SessionModel? get session => _session;

  /// Initialize once at app start
  Future<void> load() async {
    try {
      _session = await storage.read();
    } catch (e) {
      rethrow;
    }
  }

  /// Save session
  Future<void> setToken(Tokens token) async {
    await storage.writeToken(token);
  }

  /// Clear session (logout)
  Future<void> clear() async {
    _session = null;
    await storage.clear();
  }

  bool get isAuthenticated => _session != null;

  Future<void> skipOnboarding() async {
    try {
      await storage.userSkippedOnboarding();
    } catch (e) {
      rethrow;
    }
  }
}
