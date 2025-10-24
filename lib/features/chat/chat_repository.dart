// lib/features/chat/chat_repository.dart

import '../../core/api_client.dart';
import '../../core/models.dart';

class ChatRepository {
  // El repositorio DEPENDE del ApiClient.
  final ApiClient _apiClient;

  ChatRepository(this._apiClient);

  /// Método de alto nivel para "preguntar" algo al bot.
  ///
  /// Este método prepara los datos para el ApiClient.
  /// En este caso, solo pasa el mensaje y una historia vacía. [cite: 15]
  Future<String> ask(String message) async {
    // Por ahora, la historia siempre es vacía según la especificación
    final List<ChatMessage> history = []; 
    
    // Aquí podríamos transformar la 'history' si fuera necesario,
    // pero para esta tarea, la pasamos vacía al cliente.
    return await _apiClient.postChat(message, []);
  }
}