import 'package:flutter/material.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: Stack(
            children: [
              const CircleAvatar(
                backgroundImage: NetworkImage('https://placehold.co/100x100/png'),
                radius: 25,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, size: 20, color: Colors.white),
                ),
              ),
            ],
          ),
          title: const Text("My Status", style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text("Tap to add status update"),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text("Recent updates", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        ),
        // Dummy statuses
        for (int i = 1; i <= 5; i++)
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: const CircleAvatar(
                backgroundImage: NetworkImage('https://placehold.co/100x100/png'),
                radius: 22,
              ),
            ),
            title: Text("Contact $i", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Today, 10:0$i AM"),
          ),
      ],
    );
  }
}
