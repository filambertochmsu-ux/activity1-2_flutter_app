import 'package:flutter/material.dart';

class GridLikePage extends StatelessWidget {
  const GridLikePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Grid-like Layout"),
          backgroundColor: Colors.purple),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(child: Container(color: Colors.red, height: 100)),
              Expanded(child: Container(color: Colors.green, height: 100)),
            ],
          ),
          Row(
            children: [
              Expanded(child: Container(color: Colors.blue, height: 100)),
              Expanded(child: Container(color: Colors.orange, height: 100)),
            ],
          ),
        ],
      ),
    );
  }
}
