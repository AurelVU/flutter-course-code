// Pattern matching (Dart 3) — switch expressions, destructuring,
// if-case, guarded patterns.
// Run: dart run bin/pattern_matching.dart

void main() {
  // 1. Switch expression on type + values.
  for (final value in <Object?>[0, 1, 'two', [1, 2, 3], null]) {
    print('$value -> ${describe(value)}');
  }

  // 2. Destructuring a list.
  const xs = [10, 20, 30];
  if (xs case [final a, _, final c]) {
    print('list head=$a, tail=$c');
  }

  // 3. Guarded case.
  final age = 25;
  final group = switch (age) {
    < 13 => 'child',
    >= 13 && < 18 => 'teen',
    >= 18 && < 65 => 'adult',
    _ => 'senior',
  };
  print('age $age -> $group');

  // 4. Record destructuring.
  const point = (x: 3, y: 4);
  if (point case (x: final x, y: final y) when x > 0 && y > 0) {
    print('point in Q1: ($x, $y)');
  }
}

String describe(Object? o) => switch (o) {
      null => 'nothing',
      0 => 'zero',
      final int n when n.isOdd => 'odd int $n',
      final int n => 'even int $n',
      final String s => 'string "$s"',
      [final first, ...] => 'list starting with $first',
      _ => 'something else',
    };
