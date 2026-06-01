# M1 — Setup + Dart Foundation

Course module 1 introduces Dart and the Flutter toolchain.

## Sub-projects

- [`dart_playground/`](dart_playground/) — pure Dart console examples for
  lesson 1.4 (null safety, async/Stream, mixins, extensions, sealed
  classes, records, pattern matching). Each topic is one file under
  `bin/`, run with `dart run bin/<file>.dart`.
- [`hello_world/`](hello_world/) — default `flutter create` app, kept
  almost verbatim, with comments and a README to support the
  *hot reload vs hot restart* discussion in lesson 1.3.

## Lessons mapped

| Lesson | File / Project |
|---|---|
| 1.3 — Project structure, hot reload vs hot restart | `hello_world/` |
| 1.4 — Dart specifics | every file under `dart_playground/bin/` |
| 1.5 — First Scaffold | `hello_world/lib/main.dart` |
