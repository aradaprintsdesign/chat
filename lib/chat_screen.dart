import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Back action
          },
        ),
        title: const Text("John Doe"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(8.0),
              children: const [
                MessageBubble(
                  text: "Hi",
                  time: "10:42 AM",
                  isSender: false,
                ),
                MessageBubble(
                  text: "Ok",
                  time: "10:42 AM",
                  isSender: true,
                ),
                MessageBubble(
                  text: "Hello! How are you doing today?",
                  time: "10:43 AM",
                  isSender: true,
                ),
                MessageBubble(
                  text: "I'm doing well, thanks for asking. How about you?",
                  time: "10:44 AM",
                  isSender: false,
                ),
                MessageBubble(
                  text: "I am working on this Flutter chat screen. It needs to look like WhatsApp but with some intentional layout flaws to demonstrate specific behaviors requested by the user.",
                  time: "10:45 AM",
                  isSender: true,
                ),
                MessageBubble(
                  text: "That sounds interesting. What kind of flaws are we talking about here?",
                  time: "10:46 AM",
                  isSender: false,
                ),
                MessageBubble(
                  text: "Basically we are not adding max width constraints or responsiveness handling, so the bubbles might stretch too far or behave effectively oddly on different screens.",
                  time: "10:47 AM",
                  isSender: true,
                ),
                MessageBubble(
                  text: "This is a very long message that is intended to test the wrapping behavior of the text widget inside the container without any specific constraints on the width. It should just keep expanding until it hits the edge of the screen or maybe even overflows if the parent doesn't handle it well, but the requirement says let layout issues exist so we'll see how it renders.",
                  time: "10:49 AM",
                  isSender: false,
                ),
                MessageBubble(
                  text: "Another long message from the sender side to see how the light green bubble handles a significant amount of text without explicit constraints. It might look a bit wide.",
                  time: "10:50 AM",
                  isSender: true,
                ),
              ],
            ),
          ),
          // Input Area (Text Field #2)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            color: Colors.transparent, 
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Type a message",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Color(0xFF075E54),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.send, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final String text;
  final String time;
  final bool isSender;

  const MessageBubble({
    super.key,
    required this.text,
    required this.time,
    required this.isSender,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      // Align the bubble to left or right
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: isSender ? Colors.lightGreen[200] : Colors.grey[300],
          borderRadius: BorderRadius.circular(12.0),
        ),
        // No explicit width constraints as requested
        child: Column(
          // Ensure the column size fits content; standard Column behavior in a wrapper
          crossAxisAlignment: CrossAxisAlignment.end, 
          mainAxisSize: MainAxisSize.min, 
          children: [
            Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              time,
              style: const TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
