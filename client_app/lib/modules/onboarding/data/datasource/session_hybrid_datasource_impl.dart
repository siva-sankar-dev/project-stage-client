// ------------------------------------------------------------ //
//  session_hybrid_datasource_impl.dart
//
//  Created by Siva Sankar on 2026-01-13.
// ------------------------------------------------------------ //

part of 'session_hybrid_datasource.dart';

class SessionHybridDatasourceImpl implements SessionHybridDatasource {
  final SessionManager _sessionManager;
  SessionHybridDatasourceImpl(this._sessionManager);

  @override
  Future<SessionModel?> validateSession() async {
    try {
      await _sessionManager.load();
      return _sessionManager.session;
    } catch (e) {
      rethrow;
    }
  }
  
  @override
  Future<void> skipOnboarding() async{
    try {
      await _sessionManager.skipOnboarding();
    } catch (e) {
      rethrow;
    }
  }
}
