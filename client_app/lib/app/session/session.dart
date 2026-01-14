import 'package:client_app/app/session/database/app_database.dart';
import 'package:client_app/app/session/session_manager.dart';
import 'package:client_app/app/session/session_store.dart';
import 'package:client_app/app/session/session_store_impl.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

void registerSession(GetIt sl) {
  sl.registerLazySingleton(() => FlutterSecureStorage());
  sl.registerLazySingleton(() => AppDatabase());
  sl.registerLazySingleton<SessionStorage>(
    () => SessionStoreImpl(secureStorage: sl(), database: sl<AppDatabase>()),
  );
  sl.registerLazySingleton(() => SessionManager(sl<SessionStorage>()));
}
