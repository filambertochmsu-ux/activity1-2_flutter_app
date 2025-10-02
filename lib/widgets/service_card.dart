import 'package:flutter/material.dart';
import 'custom_button.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String description;
  final String price;
  final IconData icon;

  const ServiceCard({
    Key? key,
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 36, color: Colors.purple),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description),
            const SizedBox(height: 10),
            Text("Price: $price",
                style: const TextStyle(
                    color: Colors.purple, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: CustomButton(
                text: "Book Now",
                icon: Icons.book_online,
                onPressed: () {
                  // simple demo confirmation
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Booking selected: $title")),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
