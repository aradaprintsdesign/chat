import 'package:flutter/material.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(
            backgroundImage: NetworkImage('https://placehold.co/100x100/png'),
          ),
          title: Text("Contact $index", style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Row(
            children: [
              Icon(
                index % 2 == 0 ? Icons.call_made : Icons.call_received,
                color: index % 2 == 0 ? Colors.green : Colors.red,
                size: 16,
              ),
              const SizedBox(width: 5),
              const Text("Yesterday, 10:23 PM"),
            ],
          ),
          trailing: Icon(
            index % 3 == 0 ? Icons.videocam : Icons.call,
            color: const Color(0xFF075E54),
          ),
        );
      },
    );
  }
}
