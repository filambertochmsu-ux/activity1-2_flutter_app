import 'package:flutter/material.dart';

class TwoButtonsColumnPage extends StatelessWidget {
  const TwoButtonsColumnPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Two Buttons Column"),
          backgroundColor: Colors.purple),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () {}, child: const Text("Button 1")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: const Text("Button 2")),
          ],
        ),
      ),
    );
  }
}
