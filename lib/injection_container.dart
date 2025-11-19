import 'package:bloc_cleancode_sample/features/auth/data/datasources/auth_remote_data.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/presentation/bloc/login_bloc.dart';

// Service Locator instance
final sl = GetIt.instance;

Future<void> init() async {
  // =========== PRESENTATION LAYER ===========
  // BLoC - Created new every time (Factory)
  sl.registerFactory(() => LoginBloc(loginUser: sl()));

  // =========== DOMAIN LAYER ===========
  // Use Cases - Single instance (Lazy Singleton)
  sl.registerLazySingleton(() => LoginUser(sl()));

  // =========== DATA LAYER ===========
  // Repository Implementation
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl(), logger: sl()),
  );

  // =========== EXTERNAL DEPENDENCIES ===========
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => Logger());
}
