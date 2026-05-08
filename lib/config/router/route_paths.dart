class RoutePaths {
  const RoutePaths._();

  static const splash = '/';
  static const login = '/login';
  static const signUp = '/signup';
  static const notes = '/notes';
  static const createNote = '/notes/new';

  static String editNote(String noteId) => '/notes/$noteId/edit';
}
