# dart_playground

Standalone Dart command-line examples for **M1: Setup + Dart Foundation**.
Each file is independent and runnable on its own.

## Run

```bash
dart pub get

dart run bin/null_safety.dart
dart run bin/async_await.dart
dart run bin/streams.dart
dart run bin/mixins.dart
dart run bin/extensions.dart
dart run bin/sealed_classes.dart
dart run bin/records.dart
dart run bin/pattern_matching.dart
```

## What is where

| File | Topic | Lesson |
|---|---|---|
| `bin/null_safety.dart` | `Type` vs `Type?`, `??`, `?.`, `??=`, `!`, `late` | 1.4 |
| `bin/async_await.dart` | `Future`, sequential vs `Future.wait`, error handling | 1.4 |
| `bin/streams.dart` | generator streams, transformations, broadcast | 1.4 |
| `bin/mixins.dart` | `mixin` + `with`, multiple mixins | 1.4 |
| `bin/extensions.dart` | `extension X on T` | 1.4 |
| `bin/sealed_classes.dart` | sealed + exhaustive `switch` | 1.4 |
| `bin/records.dart` | tuples with named fields, destructuring | 1.4 |
| `bin/pattern_matching.dart` | switch expression, patterns, guards | 1.4 |
