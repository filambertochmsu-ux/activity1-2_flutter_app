import 'package:flutter/material.dart';

class HelloStateful extends StatefulWidget {
  const HelloStateful({Key? key}) : super(key: key);

  @override
  State<HelloStateful> createState() => _HelloStatefulState();
}

class _HelloStatefulState extends State<HelloStateful> {
  int _count = 0;

  void _increment() => setState(() => _count++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello Stateful')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                'You pressed the button $_count time${_count == 1 ? '' : 's'}'),
            const SizedBox(height: 16),
            ElevatedButton(
                onPressed: _increment, child: const Text('Increment')),
          ],
        ),
      ),
    );
  }
}
