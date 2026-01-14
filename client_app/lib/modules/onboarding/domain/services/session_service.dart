// ------------------------------------------------------------ //
//  session_service.dart
//
//  Created by Siva Sankar on 2026-01-13.
// ------------------------------------------------------------ //

import 'package:client_app/app/utils/z_generics.dart';
import 'package:client_app/modules/onboarding/domain/entities/session.dart';
import 'package:client_app/modules/onboarding/domain/repositories/session_repository.dart';
import 'package:dartz/dartz.dart';

class SessionService {
  final SessionRepository _repository;
  SessionService(this._repository);

  Future<Either<UserState, Failure>> validateSession() =>
      _repository.validateSession();

  Future<Either<bool, Failure>> skipOnboarding() => _repository.skipOnboarding();
}
