// Future, async/await, parallel vs sequential execution.
// Run: dart run bin/async_await.dart

import 'dart:async';

void main() async {
  print('--- sequential ---');
  final sw = Stopwatch()..start();
  final a = await fetchUser(1);
  final b = await fetchUser(2);
  print('got $a, $b in ${sw.elapsedMilliseconds}ms');

  print('--- parallel (Future.wait) ---');
  sw
    ..reset()
    ..start();
  final results = await Future.wait<String>([fetchUser(3), fetchUser(4)]);
  print('got $results in ${sw.elapsedMilliseconds}ms');

  print('--- error handling ---');
  try {
    await flaky();
  } on StateError catch (e) {
    print('caught StateError: ${e.message}');
  }

  print('--- microtask vs event ---');
  scheduleMicrotask(() => print('microtask'));
  Timer.run(() => print('event-loop task'));
  await Future<void>.delayed(const Duration(milliseconds: 10));
}

Future<String> fetchUser(int id) async {
  await Future<void>.delayed(const Duration(milliseconds: 200));
  return 'user#$id';
}

Future<void> flaky() async {
  await Future<void>.delayed(const Duration(milliseconds: 50));
  throw StateError('boom');
}
