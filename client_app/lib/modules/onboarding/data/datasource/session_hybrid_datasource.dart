// ------------------------------------------------------------ //
//  session_datasource.dart
//
//  Created by Siva Sankar on 2026-01-13.
// ------------------------------------------------------------ //

import 'package:client_app/app/session/session_manager.dart';
import 'package:client_app/app/session/session_model.dart';

part 'session_hybrid_datasource_impl.dart';

abstract class SessionHybridDatasource {
  Future<SessionModel?> validateSession();
  Future<void> skipOnboarding();
}
