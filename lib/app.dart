import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'config/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/cubit/session_cubit.dart';
import 'features/notes/presentation/cubit/note_editor_cubit.dart';
import 'features/notes/presentation/cubit/notes_cubit.dart';
import 'injection/injection.dart';

class NoteSphereApp extends StatelessWidget {
  const NoteSphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<SessionCubit>()..startListening()),
        BlocProvider(create: (_) => getIt<AuthCubit>()),
        BlocProvider(create: (_) => getIt<NotesCubit>()),
        BlocProvider(create: (_) => getIt<NoteEditorCubit>()),
      ],
      child: Builder(
        builder: (context) {
          final router = AppRouter.create(context.read<SessionCubit>());

          return ScreenUtilInit(
            designSize: const Size(390, 844),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (_, __) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                title: 'NoteSphere',
                theme: AppTheme.light(),
                routerConfig: router,
                builder: (context, child) {
                  final mediaQuery = MediaQuery.of(context);
                  return MediaQuery(
                    data: mediaQuery.copyWith(
                      textScaler: mediaQuery.textScaler.clamp(
                        minScaleFactor: 0.95,
                        maxScaleFactor: 1.1,
                      ),
                    ),
                    child: child ?? const SizedBox.shrink(),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
