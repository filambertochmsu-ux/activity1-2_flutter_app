import 'package:flutter/material.dart';

class ExpandedLayoutPage extends StatelessWidget {
  const ExpandedLayoutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Expanded Layout"), backgroundColor: Colors.purple),
      body: Row(
        children: [
          Expanded(child: Container(color: Colors.red, height: 100)),
          Expanded(child: Container(color: Colors.green, height: 100)),
        ],
      ),
    );
  }
}
