part of 'session_repository.dart';

class SessionRepositoryImpl implements SessionRepository {
  final SessionHybridDatasource _datasource;
  SessionRepositoryImpl(this._datasource);
  @override
  Future<Either<UserState, Failure>> validateSession() async {
    try {
      final session = await _datasource.validateSession();

      // 1️⃣ No session → first launch, not authenticated
      if (session == null) {
        return Left(_unauthenticated(onboardingSkipped: false));
      }

      // 2️⃣ Authenticated session → user always exists
      if (session.isAuthenticated()) {
        final user = session.user!;

        return Left(
          UserState(
            isAuthenticated: true,
            onboardingSkipped: false,
            isOrganizer: user.role == 'organizer',
          ),
        );
      }

      // 3️⃣ Session exists but not authenticated → first launch
      return Left(
        _unauthenticated(
          onboardingSkipped: session.user?.onBoardingSkipped ?? false,
        ),
      );
    } catch (e) {
      return Right(Failure('Validation Failed', cause: e));
    }
  }

  UserState _unauthenticated({required bool onboardingSkipped}) {
    return UserState(
      isAuthenticated: false,
      onboardingSkipped: onboardingSkipped,
      isOrganizer: false,
    );
  }

  @override
  Future<Either<bool, Failure>> skipOnboarding() async {
    try {
      await _datasource.skipOnboarding();
      return Left(true);
    } catch (e) {
      return Right(Failure('Validation Failed', cause: e));
    }
  }
}
