import 'package:client_app/app/session/database/app_database.dart';
import 'package:client_app/app/session/session_model.dart';
import 'package:client_app/app/session/session_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionStoreImpl implements SessionStorage {
  final FlutterSecureStorage secureStorage;
  final AppDatabase database;

  SessionStoreImpl({required this.secureStorage, required this.database});
  @override
  Future<void> clear() async {
    await secureStorage.deleteAll();
  }

  @override
  Future<SessionModel?> read() async {
    final accessToken = await secureStorage.read(key: 'access_token');
    final refreshToken = await secureStorage.read(key: 'refresh_token');
    Tokens? tokens;
    if (accessToken != null && refreshToken != null) {
      tokens = Tokens(accessToken: accessToken, refreshToken: refreshToken);
    }
    final userModel = await database.getUser();
    UserProfile? userProfile;
    if (userModel != null) {
      userProfile = UserProfile.fromUserTable(userModel);
    }
    return SessionModel(tokens: tokens, user: userProfile);
  }

  @override
  Future<void> writeToken(Tokens token) async {
    await secureStorage.write(key: 'access_token', value: token.accessToken);
    await secureStorage.write(key: 'refresh_token', value: token.refreshToken);
  }

  @override
  Future<void> userSkippedOnboarding() async {
    try {
      await database.saveUser(UsersCompanion.insert());
      await database.skipOnboarding();
    } catch (e) {
      rethrow;
    }
  }
}
