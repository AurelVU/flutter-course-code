# flutter-course-code

Companion code for the Stepik course **«Flutter»**
([stepik.org/course/286229](https://stepik.org/course/286229/syllabus)).

Each subdirectory is a self-contained project mapped to a course module.
Students clone this repo once and run the demos with `flutter run` /
`dart run` as they go through the lessons.

> **Toolchain used while preparing this repo**
> Flutter 3.41.6 • Dart 3.11.4 (stable, 2026-03)

## Quick start

```bash
git clone https://github.com/AurelVU/flutter-course-code.git
cd flutter-course-code
```

Then `cd` into any module's subproject and run:

```bash
flutter pub get
flutter run             # for Flutter projects
dart pub get && dart run bin/<file>.dart   # for the dart_playground
```

## Modules

| Module | Folder | Scope | What you get |
|---|---|---|---|
| M1 — Setup + Dart Foundation | [`m01_setup/`](m01_setup/) | Full | `dart_playground` (null safety, async, mixins, extensions, sealed, records, patterns) + `hello_world` (default counter app annotated) |
| M2 — Widgets & Layout | [`m02_widgets/`](m02_widgets/) | Full | `widgets_demo` — 7 demo screens, one per lesson |
| M3 — Navigation & Forms | [`m03_navigation/`](m03_navigation/) | Full | `nav_forms_demo` — go_router routes, form validation, adaptive dialogs |
| M4 — Provider + ChangeNotifier | [`m04_provider/`](m04_provider/) | **Skeleton** | `tmdb_provider` — popular movies screen wired on mock data, other screens scaffolded |
| M5 — BLoC + Clean Architecture | [`m05_bloc_clean/`](m05_bloc_clean/) | **Skeleton** | `tmdb_bloc_clean` — domain/data/presentation layered, one fully working flow |
| M6 — Production polish | [`m06_prod/`](m06_prod/) | **Skeleton** | `tmdb_prod` — Hive favorites, dark theme, connectivity, signing docs |
| M7 — AI-assisted development | [`m07_ai/`](m07_ai/) | Full | `CLAUDE.md.example`, `.cursorrules.example`, `prompts.md`, MCP configs |
| M8 — Capstone | [`m08_capstone/`](m08_capstone/) | Full | `RUBRIC.md` (15-point grading) + blank `starter/` scaffold |

### Skeleton vs full

- **Full** modules compile and run end-to-end. Use them as ground truth.
- **Skeleton** modules (M4-M6) ship a working file layout, dependencies,
  one functional screen and a clear set of `TODO` comments. The full
  implementation is the student's job — guided by the Stepik lessons.

## CI

Every push runs [`.github/workflows/ci.yml`](.github/workflows/ci.yml):
matrix job over each sub-project, `flutter pub get && flutter analyze && flutter test`
(or `dart pub get && dart analyze` for the dart-only project).

## License

[MIT](LICENSE) — Copyright (c) 2026 Vladimir Ushakov (AurelVU).
