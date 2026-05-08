import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../features/auth/data/datasources/auth_remote_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/observe_auth_state.dart';
import '../features/auth/domain/usecases/sign_in.dart';
import '../features/auth/domain/usecases/sign_out.dart';
import '../features/auth/domain/usecases/sign_up.dart';
import '../features/auth/presentation/cubit/auth_cubit.dart';
import '../features/auth/presentation/cubit/session_cubit.dart';
import '../features/notes/data/datasources/notes_remote_data_source.dart';
import '../features/notes/data/repositories/notes_repository_impl.dart';
import '../features/notes/domain/repositories/notes_repository.dart';
import '../features/notes/domain/usecases/delete_note.dart';
import '../features/notes/domain/usecases/save_note.dart';
import '../features/notes/domain/usecases/watch_notes.dart';
import '../features/notes/presentation/cubit/note_editor_cubit.dart';
import '../features/notes/presentation/cubit/notes_cubit.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  if (getIt.isRegistered<FirebaseAuth>()) return;

  getIt
    ..registerSingleton(FirebaseAuth.instance)
    ..registerSingleton(FirebaseFirestore.instance)
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => FirebaseAuthRemoteDataSource(getIt()),
    )
    ..registerLazySingleton<NotesRemoteDataSource>(
      () => FirestoreNotesRemoteDataSource(getIt()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<NotesRepository>(
      () => NotesRepositoryImpl(getIt()),
    )
    ..registerLazySingleton(() => ObserveAuthState(getIt()))
    ..registerLazySingleton(() => SignIn(getIt()))
    ..registerLazySingleton(() => SignUp(getIt()))
    ..registerLazySingleton(() => SignOut(getIt()))
    ..registerLazySingleton(() => WatchNotes(getIt()))
    ..registerLazySingleton(() => SaveNote(getIt()))
    ..registerLazySingleton(() => DeleteNote(getIt()))
    ..registerFactory(() => SessionCubit(getIt(), getIt()))
    ..registerFactory(() => AuthCubit(getIt(), getIt()))
    ..registerFactory(() => NotesCubit(getIt(), getIt(), getIt()))
    ..registerFactory(() => NoteEditorCubit(getIt(), getIt()));
}
