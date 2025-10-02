import 'package:flutter/material.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Our Services"),
        backgroundColor: Colors.purple,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt, color: Colors.purple),
            title: const Text("Portrait Photography"),
            subtitle:
                const Text("Professional individual and group portraits."),
          ),
          ListTile(
            leading: const Icon(Icons.event, color: Colors.purple),
            title: const Text("Event Photography"),
            subtitle: const Text("Capture special events and celebrations."),
          ),
          ListTile(
            leading: const Icon(Icons.landscape, color: Colors.purple),
            title: const Text("Outdoor Photography"),
            subtitle: const Text("Beautiful moments in natural settings."),
          ),

          const SizedBox(height: 20),

          // Grid-like Layout using Row + Column
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Icon(Icons.camera_alt, size: 40, color: Colors.purple),
                    Icon(Icons.brush, size: 40, color: Colors.purple),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Icon(Icons.lightbulb, size: 40, color: Colors.purple),
                    Icon(Icons.people, size: 40, color: Colors.purple),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
