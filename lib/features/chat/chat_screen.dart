// lib/features/chat/chat_screen.dart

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
    // Obtenemos la instancia del controlador usando Provider
    // 'watch' significa que este widget se reconstruirá si 'notifyListeners' es llamado
    final controller = context.watch<ChatController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chatbot RAG"), // [cite: 49]
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.blueGrey[50],
      body: Column(
        children: [
          // 1. Lista de mensajes (historial) [cite: 52]
          Expanded(
            child: ListView.builder(
              // 'reverse: true' hace que la lista empiece desde abajo
              // y se alinee con el InputBar, perfecto para un chat.
              reverse: true,
              padding: const EdgeInsets.all(8),
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {
                final message = controller.messages[index];
                return MessageBubble(message: message);
              },
            ),
          ),

          // 2. Mostrar error si existe [cite: 74]
          if (controller.errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                controller.errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ),

          // 3. Indicador de "Escribiendo..." [cite: 60]
          // Usamos un Consumer para que solo este widget se reconstruya
          // cuando 'isLoading' cambie, optimizando el rendimiento.
          Consumer<ChatController>(
            builder: (context, controller, child) {
              // Mostrar solo si está cargando [cite: 63]
              return controller.isLoading
                  ? const TypingIndicator()
                  : const SizedBox.shrink(); // No mostrar nada
            },
          ),
          
          // 4. Barra de entrada 
          InputBar(
            isLoading: controller.isLoading,
            onSend: (text) {
              // Usamos 'read' dentro de un callback porque no necesitamos
              // "ver" los cambios, solo "llamar" a una función.
              context.read<ChatController>().sendMessage(text);
            },
          ),
        ],
      ),
    );
  }
}