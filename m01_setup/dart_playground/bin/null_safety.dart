// Null safety — Dart treats `Type` and `Type?` as different types.
// Run: dart run bin/null_safety.dart

void main() {
  // Non-nullable: must be initialised before being read.
  const String city = 'Moscow';
  print('city = $city');

  // Nullable: can be null. The `?` makes the difference.
  String? nickname;
  print('nickname before assignment: $nickname');
  nickname = 'aurelvu';
  print('nickname after assignment:  $nickname');

  // Null-aware operators.
  final String? maybe = pickNicknameOrNull(showNickname: false);

  // ?? — fallback when null.
  print('display name: ${maybe ?? 'anonymous'}');

  // ?. — call only when not null.
  print('length: ${maybe?.length}');

  // ??= — assign only when null. The second `??=` is a no-op at runtime;
  // the analyzer also detects this and warns, hence the `ignore` comment.
  String? cached;
  cached ??= 'computed-once';
  // Teaching purposes: the analyzer correctly says this is dead code.
  // ignore: dead_null_aware_expression, dead_code
  cached ??= 'this-is-ignored';
  print('cached = $cached');

  // ! — assert non-null at runtime. Use sparingly.
  final String forced = pickNicknameOrNull(showNickname: true)!;
  print('forced = $forced');

  // `late` — promise to assign before first read.
  late final String resolved;
  resolved = expensiveCompute();
  print('resolved = $resolved');
}

String? pickNicknameOrNull({required bool showNickname}) {
  return showNickname ? 'aurelvu' : null;
}

String expensiveCompute() {
  // Pretend this is heavy work.
  return 'done';
}
