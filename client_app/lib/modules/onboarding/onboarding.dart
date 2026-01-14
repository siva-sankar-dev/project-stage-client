import 'package:client_app/app/session/session_manager.dart';
import 'package:client_app/modules/onboarding/data/datasource/session_hybrid_datasource.dart';
import 'package:client_app/modules/onboarding/domain/repositories/session_repository.dart';
import 'package:client_app/modules/onboarding/domain/services/session_service.dart';
import 'package:client_app/modules/onboarding/presentation/cubit/auth_cubit.dart';
import 'package:client_app/modules/onboarding/presentation/cubit/splash_cubit.dart';
import 'package:get_it/get_it.dart';

void registerOnboarding(GetIt sl) {
  sl.registerLazySingleton<SessionHybridDatasource>(
    () => SessionHybridDatasourceImpl(sl<SessionManager>()),
  );
  sl.registerLazySingleton<SessionRepository>(
    () => SessionRepositoryImpl(sl<SessionHybridDatasource>()),
  );
  sl.registerLazySingleton(() => SessionService(sl<SessionRepository>()));
  sl
    ..registerFactory(() => SplashCubit(sl<SessionService>()))
    ..registerFactory(() => AuthCubit(sessionService: sl<SessionService>()));
}
