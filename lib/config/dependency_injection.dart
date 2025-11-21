import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../data/repositories/auth_repository_impl.dart';
import '../data/repositories/bet_repository_impl.dart';
import '../data/repositories/chat_repository_impl.dart';
import '../data/repositories/event_repository_impl.dart';
import '../data/repositories/team_repository_impl.dart';
import '../data/repositories/user_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/bet_repository.dart';
import '../domain/repositories/chat_repository.dart';
import '../domain/repositories/event_repository.dart';
import '../domain/repositories/team_repository.dart';
import '../domain/repositories/user_repository.dart';
import '../presentation/auth/bloc/auth_bloc.dart';
import '../core/theme/theme_cubit.dart';

/// Dependency Injection Container
final getIt = GetIt.instance;

/// Initialize all dependencies
Future<void> setupDependencies() async {
  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  getIt.registerLazySingleton<Uuid>(() => const Uuid());

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      firebaseAuth: getIt<FirebaseAuth>(),
      firestore: getIt<FirebaseFirestore>(),
    ),
  );

  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(firestore: getIt<FirebaseFirestore>()),
  );

  getIt.registerLazySingleton<TeamRepository>(
    () => TeamRepositoryImpl(firestore: getIt<FirebaseFirestore>()),
  );

  getIt.registerLazySingleton<EventRepository>(
    () => EventRepositoryImpl(firestore: getIt<FirebaseFirestore>()),
  );

  getIt.registerLazySingleton<BetRepository>(
    () => BetRepositoryImpl(
      firestore: getIt<FirebaseFirestore>(),
      uuid: getIt<Uuid>(),
    ),
  );

  getIt.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      firestore: getIt<FirebaseFirestore>(),
      uuid: getIt<Uuid>(),
    ),
  );

  // BLoCs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      authRepository: getIt<AuthRepository>(),
      userRepository: getIt<UserRepository>(),
    ),
  );

  // Cubits
  getIt.registerLazySingleton<ThemeCubit>(
    () => ThemeCubit(getIt<SharedPreferences>()),
  );
}

