// Stream — a sequence of async values.
// Run: dart run bin/streams.dart

import 'dart:async';

void main() async {
  // 1. Single-subscription stream from a generator.
  print('--- generator ---');
  await for (final tick in clock(maxTicks: 3)) {
    print('tick $tick');
  }

  // 2. Stream transformations: where / map / take.
  print('--- transformations ---');
  final even = clock(maxTicks: 6)
      .where((t) => t.isEven)
      .map((t) => 'even=$t')
      .take(2);
  await for (final v in even) {
    print(v);
  }

  // 3. Broadcast stream + multiple listeners.
  print('--- broadcast ---');
  final controller = StreamController<int>.broadcast();
  final sub1 = controller.stream.listen((v) => print('L1 $v'));
  final sub2 = controller.stream.listen((v) => print('L2 $v'));
  controller
    ..add(1)
    ..add(2);
  await Future<void>.delayed(const Duration(milliseconds: 10));
  await sub1.cancel();
  await sub2.cancel();
  await controller.close();
}

Stream<int> clock({required int maxTicks}) async* {
  for (var i = 0; i < maxTicks; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    yield i;
  }
}
