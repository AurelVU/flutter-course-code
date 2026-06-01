// `flutter create hello_world` produces this default counter app.
// We keep it almost verbatim and add comments explaining what happens
// during HOT RELOAD vs HOT RESTART vs FULL RESTART. See README.md.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        // HOT RELOAD experiment 1:
        //   Change `Colors.deepPurple` to `Colors.green` and save.
        //   The colour scheme updates, but the counter value below survives.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Hello, Flutter'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({required this.title, super.key});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // HOT RELOAD experiment 2:
  //   Increment the counter a few times in the running app.
  //   Save the file with no changes → counter survives (hot reload preserves
  //   State objects).
  //   Now press `R` in the terminal (hot restart). The counter resets to 0
  //   because the State object is recreated from scratch.
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // setState tells Flutter the State changed; it schedules a rebuild.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: theme.textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
