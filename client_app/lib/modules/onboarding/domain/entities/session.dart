class UserState {
  final bool isAuthenticated;
  final bool onboardingSkipped;
  final bool isOrganizer;
  UserState({
    required this.isAuthenticated,
    required this.onboardingSkipped,
    required this.isOrganizer,
  });
}
