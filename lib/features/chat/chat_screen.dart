import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'chat_controller.dart';
import '../../widgets/input_bar.dart';
import '../../widgets/message_bubble.dart';
import '../../widgets/typing_indicator.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ChatController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chatbot RAG"),
        elevation: 0,
        backgroundColor: Colors.grey.shade100,
        foregroundColor: Colors.black87,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.grey.shade100,
              Colors.grey.shade200,
            ],
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(8),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return MessageBubble(message: message);
                },
              ),
            ),
            if (controller.errorMessage != null)
              Container(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  controller.errorMessage!,
                  style: TextStyle(
                    color: Colors.red.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            Consumer<ChatController>(
              builder: (context, controller, child) {
                return controller.isLoading
                    ? const TypingIndicator()
                    : const SizedBox.shrink();
              },
            ),
            InputBar(
              isLoading: controller.isLoading,
              onSend: (text) {
                context.read<ChatController>().sendMessage(text);
              },
            ),
          ],
        ),
      ),
    );
  }
}