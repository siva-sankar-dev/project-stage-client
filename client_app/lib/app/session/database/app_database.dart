import 'dart:io';
import 'package:client_app/app/session/database/table/user_table.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Users])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  // -----------------------------
  // SINGLE USER LOGIC
  // -----------------------------

  /// Save or update the single user
  Future<void> saveUser(UsersCompanion user) async {
    final existing = await getUser();

    if (existing == null) {
      await into(users).insert(user);
    } else {
      await update(users).write(user);
    }
  }

  /// Get the single user
  Future<User?> getUser() {
    return select(users).getSingleOrNull();
  }

  /// Watch the single user
  Stream<User?> watchUser() {
    return select(users).watchSingleOrNull();
  }

  // -----------------------------
  // App launch flags
  // -----------------------------

  Future<void> skipOnboarding() async {
    await update(
      users,
    ).write(const UsersCompanion(onBoardingSkipped: Value(true)));
  }

  Future<void> resetSkipOnboarding() async {
    await update(
      users,
    ).write(const UsersCompanion(onBoardingSkipped: Value(false)));
  }

  // -----------------------------
  // Reset / Logout
  // -----------------------------

  Future<void> deleteUser() async {
    await delete(users).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app.sqlite'));
    return NativeDatabase(file);
  });
}
