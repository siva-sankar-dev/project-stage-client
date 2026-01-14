import 'package:client_app/app/utils/z_generics.dart';
import 'package:client_app/modules/onboarding/data/datasource/session_hybrid_datasource.dart';
import 'package:client_app/modules/onboarding/domain/entities/session.dart';
import 'package:dartz/dartz.dart';
part 'session_repository_impl.dart';

abstract class SessionRepository {
  Future<Either<UserState, Failure>> validateSession();
  Future<Either<bool, Failure>> skipOnboarding();
}
