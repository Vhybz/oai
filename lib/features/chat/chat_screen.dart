
import 'package:flutter/material.dart';
import 'package:oai/widgets/chat_bubble.dart';
import 'package:oai/widgets/neon_input_bar.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: const [
                ChatBubble(
                  isUser: false,
                  text: 'Hello! How can I assist you today?',
                ),
                ChatBubble(
                  isUser: true,
                  text: 'Tell me about the cyberpunk aesthetic.',
                ),
                ChatBubble(
                  isUser: false,
                  text: 'Cyberpunk is a subgenre of science fiction in a futuristic setting that tends to focus on a combination of low-life and high-tech.',
                ),
              ],
            ),
          ),
          const NeonInputBar(),
        ],
      ),
    );
  }
}
