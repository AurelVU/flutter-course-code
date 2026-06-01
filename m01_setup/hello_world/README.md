# hello_world

The default `flutter create` counter app — kept almost verbatim, with
comments pointing to two small experiments for **lesson 1.3** of the
course: *Project structure, pubspec, hot reload vs hot restart*.

## Run

```bash
flutter pub get
flutter run
```

Once the app is on screen:

### Experiment 1 — hot reload preserves state

1. Tap the **+** button 3-4 times. The counter reads `4`.
2. Edit `lib/main.dart`: change `Colors.deepPurple` to `Colors.green`
   in `ColorScheme.fromSeed(seedColor: ...)`.
3. Save the file. In the terminal Flutter prints `Reloaded ... ms`.
4. The colour scheme changes — but the counter still reads `4`.
   **The `State` object survived the reload.**

### Experiment 2 — hot restart resets state

1. With the counter at some non-zero number, press `R` in the terminal.
2. Flutter prints `Restarted application in ...ms`.
3. The counter is back to `0`. **The `State` object was recreated.**

### Experiment 3 — full restart

1. Quit (`q` in the terminal) and run `flutter run` again.
2. Same effect as a hot restart from the app's point of view, but slower:
   we recompile + re-deploy the binary.

## Tests

```bash
flutter test
```
