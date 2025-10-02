import 'package:flutter/material.dart';

class ThreeTextRowPage extends StatelessWidget {
  const ThreeTextRowPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Three Text Row"), backgroundColor: Colors.purple),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Text("Text 1", style: TextStyle(fontSize: 20)),
            Text("Text 2", style: TextStyle(fontSize: 20)),
            Text("Text 3", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
