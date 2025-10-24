// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/api_client.dart';
import 'features/chat/chat_controller.dart';
import 'features/chat/chat_repository.dart';
import 'features/chat/chat_screen.dart';

void main() {
  // --- Inyección de Dependencias Manual ---
  // 1. Creamos la instancia de más bajo nivel (habla con la red)
  final ApiClient apiClient = ApiClient();
  
  // 2. Creamos el repositorio y le "inyectamos" el cliente
  final ChatRepository chatRepository = ChatRepository(apiClient);

  // 3. Ejecutamos la App
  runApp(MyApp(repository: chatRepository));
}

class MyApp extends StatelessWidget {
  // Recibimos el repositorio para proveerlo al controlador
  final ChatRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    // 3. Proveemos el ChatController a la app 
    // ChangeNotifierProvider crea la instancia del controlador
    // y la pone a disposición de cualquier widget hijo que la pida.
    return ChangeNotifierProvider(
      create: (context) => ChatController(repository),
      child: MaterialApp(
        title: 'Chatbot RAG',
        theme: ThemeData(
          primarySwatch: Colors.blueGrey,
          scaffoldBackgroundColor: Colors.grey[100],
        ),
        debugShowCheckedModeBanner: false,
        home: const ChatScreen(),
      ),
    );
  }
}