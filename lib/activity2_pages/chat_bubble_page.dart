import 'package:flutter/material.dart';

class ChatBubblePage extends StatelessWidget {
  const ChatBubblePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Chat Bubble"), backgroundColor: Colors.purple),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.purple.shade100,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Text("Hello! This is a chat bubble."),
        ),
      ),
    );
  }
}
