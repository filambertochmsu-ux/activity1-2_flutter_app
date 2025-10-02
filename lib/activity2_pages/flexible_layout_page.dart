import 'package:flutter/material.dart';

class FlexibleLayoutPage extends StatelessWidget {
  const FlexibleLayoutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Flexible Layout"), backgroundColor: Colors.purple),
      body: Column(
        children: [
          Flexible(flex: 1, child: Container(color: Colors.orange)),
          Flexible(flex: 2, child: Container(color: Colors.blue)),
          Flexible(flex: 1, child: Container(color: Colors.green)),
        ],
      ),
    );
  }
}
