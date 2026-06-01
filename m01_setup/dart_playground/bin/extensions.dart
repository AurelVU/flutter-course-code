// Extension methods — attach methods to existing types without subclassing.
// Run: dart run bin/extensions.dart

void main() {
  print('hello'.capitalised);
  print(' moscow city '.tidy);

  print(7.isPrime);
  print(8.isPrime);

  print([1, 2, 3, 4, 5].sum);
  print(<int>[].sumOrNull);
}

extension StringX on String {
  String get capitalised =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  String get tidy => trim().split(RegExp(r'\s+')).join(' ');
}

extension IntX on int {
  bool get isPrime {
    if (this < 2) return false;
    for (var i = 2; i * i <= this; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }
}

extension IntListX on List<int> {
  int get sum => fold<int>(0, (a, b) => a + b);
  int? get sumOrNull => isEmpty ? null : sum;
}
