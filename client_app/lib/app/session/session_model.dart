import 'package:client_app/app/session/database/app_database.dart';

class SessionModel {
  final Tokens? tokens;
  final UserProfile? user;
  SessionModel({this.tokens, this.user});

  bool isAuthenticated() {
    if (tokens == null || user == null) {
      return false;
    }
    return true;
  }
}

class Tokens {
  final String accessToken;
  final String refreshToken;

  Tokens({required this.accessToken, required this.refreshToken});
}

class UserProfile {
  final String? email;
  final String? phone;

  final String? fullName;
  final String? dob;
  final String? gender;
  final String? address;

  final String role;
  final bool onBoardingSkipped;
  final bool isActive;
  final DateTime createdAt;

  const UserProfile({
    this.email,
    this.phone,
    this.fullName,
    this.dob,
    this.gender,
    this.address,
    required this.role,
    required this.onBoardingSkipped,
    required this.isActive,
    required this.createdAt,
  });

  factory UserProfile.fromUserTable(User user) {
    return UserProfile(
      email: user.email,
      phone: user.phone,
      fullName: user.fullName,
      dob: user.dob,
      gender: user.gender,
      address: user.address,
      role: user.role,
      onBoardingSkipped: user.onBoardingSkipped,
      isActive: user.isActive,
      createdAt: user.createdAt,
    );
  }
}
