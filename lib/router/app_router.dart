import 'package:go_router/go_router.dart';

import '../screens/home_screen.dart';
import '../screens/note_form_screen.dart';
import '../screens/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/note/new',
      name: 'new_note',
      builder: (context, state) => const NoteFormScreen(),
    ),
    GoRoute(
      path: '/note/edit/:id',
      name: 'edit_note',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return NoteFormScreen(noteId: id);
      },
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
