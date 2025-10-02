import 'package:flutter/material.dart';

class StackLayoutPage extends StatelessWidget {
  const StackLayoutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Stack Layout"), backgroundColor: Colors.purple),
      body: Stack(
        children: [
          Image.network("https://picsum.photos/400/300",
              fit: BoxFit.cover, width: double.infinity),
          Positioned(
            bottom: 20,
            right: 20,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: Colors.purple,
              child: const Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}
