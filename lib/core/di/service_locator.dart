import 'package:get_it/get_it.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/task_repository.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/task/task_bloc.dart';

final sl = GetIt.instance;

void setupLocator() {
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());
  sl.registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl());
  sl.registerFactory(() => AuthBloc(authRepository: sl()));
  sl.registerFactory(() => TaskBloc(taskRepository: sl()));
}