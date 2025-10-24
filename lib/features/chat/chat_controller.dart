// lib/features/chat/chat_controller.dart

import 'package:flutter/material.dart';
import '../../core/models.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  // El controlador DEPENDE del Repositorio
  final ChatRepository _repository;

  ChatController(this._repository);

  // --- ESTADO ---
  // El estado son las variables que la UI necesita para dibujarse

  /// La lista de mensajes del chat
  final List<ChatMessage> _messages = [];
  
  /// Estado de carga (para mostrar "Preparando respuesta...") [cite: 60, 63]
  bool _isLoading = false;
  
  /// Mensaje de error (si algo falla) [cite: 21]
  String? _errorMessage;

  // --- GETTERS ---
  // La UI accede al estado de forma segura a través de 'getters'

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // --- MÉTODOS (Lógica de Negocio) ---

  /// Lógica principal para enviar un mensaje
  Future<void> sendMessage(String text) async {
    // 1. Validar que no esté vacío o cargando [cite: 59, 75]
    if (text.trim().isEmpty || _isLoading) return;

    // 2. Limpiar errores previos y añadir mensaje del usuario
    _errorMessage = null;
    _addMessage(text, ChatRole.user);

    // 3. Activar el estado de carga [cite: 17, 66]
    _isLoading = true;
    notifyListeners(); // Notifica a la UI para que se redibuje

    try {
      // 4. Llamar al repositorio para obtener la respuesta de la API
      final String answer = await _repository.ask(text);

      // 5. Añadir la respuesta del asistente
      _addMessage(answer, ChatRole.assistant);

    } catch (e) {
      // 6. Si hay un error, guardarlo en el estado [cite: 74]
      _errorMessage = e.toString().replaceFirst("Exception: ", "");
    } finally {
      // 7. Desactivar el estado de carga (en éxito o error)
      _isLoading = false;
      notifyListeners(); // Notifica a la UI para mostrar la respuesta o el error
    }
  }

  // Método privado para añadir mensajes a la lista
  void _addMessage(String content, ChatRole role) {
    // Insertamos al inicio (index 0) para que el ListView (en modo 'reverse')
    // siempre muestre lo más nuevo abajo, sin necesidad de un ScrollController.
    _messages.insert(0, ChatMessage(content: content, role: role));
  }
}