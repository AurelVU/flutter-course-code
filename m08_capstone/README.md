# M8 — Capstone

Final project: ship **your own** Flutter app using one of the two
stacks from the course.

- See [`RUBRIC.md`](RUBRIC.md) for the 15-point grading rubric.
- Use [`starter/`](starter/) as a blank scaffold — `flutter create` plus
  `very_good_analysis` and a placeholder home screen.

## Process

1. **Brainstorm a topic.** It must not be the TMDB example. A few ideas:
   - A workout / habit tracker (data: local SQLite via `drift`)
   - A book or movie tracker for a different API (Open Library, RAWG, etc.)
   - A note-taking app with markdown rendering
   - A simple e-commerce front for a public API (FakeStoreAPI, etc.)
2. **Choose ONE stack** — `Provider + ChangeNotifier` from M4 or
   `flutter_bloc + Clean Architecture` from M5. Sticking to one is
   rubric item #4.
3. **Sketch the screens.** At least three; one of them must show a
   non-trivial data list.
4. **Build.** Commit often.
5. **Polish.** Custom icon, splash, dark theme, sign the APK.
6. **Submit.** Repo URL + video + signed APK + self-check README.

## Deadlines

- 3 weeks to build
- 1 week of peer-review window

Each student reviews 3 random projects and receives 3 reviews back.
Pass / fail by mean score with threshold 11 / 15.

## Run the starter

```bash
cd starter
flutter pub get
flutter run
```

Then replace `lib/main.dart` and grow from there.
