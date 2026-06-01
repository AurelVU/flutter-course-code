// Records (Dart 3) — lightweight, ad-hoc tuples with named fields.
// Run: dart run bin/records.dart

void main() {
  // Positional + named fields.
  final ({int x, int y}) origin = (x: 0, y: 0);
  print('origin = $origin');

  // Returning multiple values from a function.
  final stats = computeStats([3, 1, 4, 1, 5, 9, 2, 6]);
  print('count=${stats.count} min=${stats.min} max=${stats.max}');

  // Destructuring with patterns.
  final (count: c, min: mn, max: mx) = stats;
  print('destructured: $c $mn $mx');

  // Records have structural equality — same shape & same values.
  print((1, 2) == (1, 2));
  print((x: 1, y: 2) == (x: 1, y: 2));
}

({int count, int min, int max}) computeStats(List<int> xs) {
  final sorted = [...xs]..sort();
  return (count: xs.length, min: sorted.first, max: sorted.last);
}
