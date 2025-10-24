// lib/core/models.dart

// Definimos los roles posibles en el chat
enum ChatRole {
  user,
  assistant
}

// Modelo de datos para un solo mensaje en la UI
class ChatMessage {
  final String content;
  final ChatRole role;

  ChatMessage({
    required this.content,
    required this.role,
  });
}