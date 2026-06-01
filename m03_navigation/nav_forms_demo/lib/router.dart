// Lesson 3.2 — go_router: paths, parameters, query, deep links.

import 'package:go_router/go_router.dart';
import 'package:nav_forms_demo/screens/details_screen.dart';
import 'package:nav_forms_demo/screens/dialogs_screen.dart';
import 'package:nav_forms_demo/screens/feedback_form_screen.dart';
import 'package:nav_forms_demo/screens/home_screen.dart';
import 'package:nav_forms_demo/screens/list_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/list',
      builder: (context, state) => const ListScreen(),
      routes: [
        GoRoute(
          // Path parameter: /list/42
          path: ':id',
          builder: (context, state) {
            final raw = state.pathParameters['id']!;
            final id = int.tryParse(raw) ?? 0;
            return DetailsScreen(id: id);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/feedback',
      builder: (context, state) => const FeedbackFormScreen(),
    ),
    GoRoute(
      path: '/dialogs',
      builder: (context, state) => const DialogsScreen(),
    ),
  ],
);
