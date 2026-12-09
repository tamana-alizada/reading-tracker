import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterModel(),
      child: const CounterApp(),
    ),
  );
}

class CounterModel extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shared Counter',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const FirstCounterScreen(),
    );
  }
}

class FirstCounterScreen extends StatelessWidget {
  const FirstCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CounterModel>().count;

    return Scaffold(
      appBar: AppBar(title: const Text('Counter — Screen 1')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Shared count: $count', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 20),
            CounterButtons(
              onIncrement: () => context.read<CounterModel>().increment(),
              onDecrement: () => context.read<CounterModel>().decrement(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SecondCounterScreen()),
              ),
              child: const Text('Open screen 2'),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondCounterScreen extends StatelessWidget {
  const SecondCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CounterModel>().count;

    return Scaffold(
      appBar: AppBar(title: const Text('Counter — Screen 2')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Shared count: $count', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 20),
            CounterButtons(
              onIncrement: () => context.read<CounterModel>().increment(),
              onDecrement: () => context.read<CounterModel>().decrement(),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterButtons extends StatelessWidget {
  const CounterButtons({
    required this.onIncrement,
    required this.onDecrement,
    super.key,
  });

  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton.filledTonal(
          onPressed: onDecrement,
          icon: const Icon(Icons.remove),
          tooltip: 'Decrease',
        ),
        const SizedBox(width: 16),
        IconButton.filled(
          onPressed: onIncrement,
          icon: const Icon(Icons.add),
          tooltip: 'Increase',
        ),
      ],
    );
  }
}
