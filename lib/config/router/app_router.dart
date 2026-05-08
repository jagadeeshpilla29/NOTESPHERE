import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notesphere/features/auth/presentation/cubit/session_state.dart';

import '../../features/auth/presentation/cubit/session_cubit.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/notes/presentation/pages/note_editor_page.dart';
import '../../features/notes/presentation/pages/notes_page.dart';
import 'go_router_refresh_stream.dart';
import 'route_paths.dart';

class AppRouter {
  const AppRouter._();

  static GoRouter create(SessionCubit sessionCubit) {
    return GoRouter(
      initialLocation: RoutePaths.splash,
      refreshListenable: GoRouterRefreshStream(sessionCubit.stream),
      redirect: (context, state) {
        final status = context.read<SessionCubit>().state.status;
        final path = state.matchedLocation;
        final isAuthPage =
            path == RoutePaths.login || path == RoutePaths.signUp;
        final isSplash = path == RoutePaths.splash;

        if (status == SessionStatus.loading) {
          return isSplash ? null : RoutePaths.splash;
        }

        if (status == SessionStatus.unauthenticated) {
          return isAuthPage ? null : RoutePaths.login;
        }

        if (isSplash || isAuthPage) {
          return RoutePaths.notes;
        }

        return null;
      },
      routes: [
        GoRoute(
          path: RoutePaths.splash,
          builder: (_, __) => const SplashPage(),
        ),
        GoRoute(
          path: RoutePaths.login,
          builder: (_, __) => const LoginPage(),
        ),
        GoRoute(
          path: RoutePaths.signUp,
          builder: (_, __) => const SignupPage(),
        ),
        GoRoute(
          path: RoutePaths.notes,
          builder: (_, __) => const NotesPage(),
          routes: [
            GoRoute(
              path: 'new',
              builder: (_, __) => const NoteEditorPage(),
            ),
            GoRoute(
              path: ':noteId/edit',
              builder: (_, state) {
                final note = state.extra as NoteEditorPayload?;
                return NoteEditorPage(
                  noteId: state.pathParameters['noteId'],
                  payload: note,
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
