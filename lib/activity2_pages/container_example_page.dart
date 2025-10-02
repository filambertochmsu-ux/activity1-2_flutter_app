import 'package:flutter/material.dart';

class ContainerExamplePage extends StatelessWidget {
  const ContainerExamplePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Container Example"),
          backgroundColor: Colors.purple),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(15),
          color: Colors.purple.shade100,
          child: const Text(
            "This is inside a Container",
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
