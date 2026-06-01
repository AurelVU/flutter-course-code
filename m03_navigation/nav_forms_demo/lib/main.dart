// M3 — Navigation & Forms.
//
// Uses go_router for declarative routing (lesson 3.1, 3.2).
// Forms with validation are in lib/screens/feedback_form_screen.dart (3.3).
// Dialogs / snackbar / bottom sheet examples — lib/screens/dialogs_screen.dart (3.4).

import 'package:flutter/material.dart';
import 'package:nav_forms_demo/router.dart';

void main() {
  runApp(const NavFormsApp());
}

class NavFormsApp extends StatelessWidget {
  const NavFormsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'M3 — Navigation & Forms',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      routerConfig: appRouter,
    );
  }
}
