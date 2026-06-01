# M3 — Navigation & Forms

A small Flutter app that demonstrates `go_router`, form validation,
adaptive dialogs, SnackBars and bottom sheets.

## Run

```bash
cd nav_forms_demo
flutter pub get
flutter run
```

## Map

| Lesson | Topic | Where to look |
|---|---|---|
| 3.1 | Imperative Navigator vs go_router | `lib/router.dart` (declarative tree) + `lib/main.dart` (`MaterialApp.router`) |
| 3.2 | Routes, path params, nested routes | `/list`, `/list/:id` in `lib/router.dart` |
| 3.3 | `Form` + `TextFormField` + validation | `lib/screens/feedback_form_screen.dart` |
| 3.4 | Dialog, SnackBar, BottomSheet | `lib/screens/dialogs_screen.dart` |
