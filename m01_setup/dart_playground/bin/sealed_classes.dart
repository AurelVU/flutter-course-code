// Sealed classes (Dart 3) — exhaustive `switch` on a closed hierarchy.
// Run: dart run bin/sealed_classes.dart

void main() {
  final results = <Result<int>>[
    Success(42),
    Failure('oops'),
  ];

  for (final r in results) {
    print(describe(r));
  }
}

sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.message);
  final String message;
}

// Exhaustive switch — the analyzer warns if a case is missing.
String describe<T>(Result<T> r) => switch (r) {
      Success(:final value) => 'ok: $value',
      Failure(:final message) => 'err: $message',
    };
