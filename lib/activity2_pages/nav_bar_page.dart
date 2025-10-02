import 'package:flutter/material.dart';

class NavBarPage extends StatelessWidget {
  const NavBarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Navigation Bar"), backgroundColor: Colors.purple),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Icon(Icons.home, size: 40, color: Colors.purple),
            Icon(Icons.search, size: 40, color: Colors.purple),
            Icon(Icons.person, size: 40, color: Colors.purple),
          ],
        ),
      ),
    );
  }
}
