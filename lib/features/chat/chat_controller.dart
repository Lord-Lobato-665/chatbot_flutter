import 'package:flutter/material.dart';
import '../../core/models.dart';
import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository _repository;

  ChatController(this._repository);

  final List<ChatMessage> _messages = [];
  
  bool _isLoading = false;
  
  String? _errorMessage;

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || _isLoading) return;

    _errorMessage = null;
    _addMessage(text, ChatRole.user);

    _isLoading = true;
    notifyListeners();

    try {
      final String answer = await _repository.ask(text);

      _addMessage(answer, ChatRole.assistant);

    } catch (e) {
      _errorMessage = e.toString().replaceFirst("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _addMessage(String content, ChatRole role) {
    _messages.insert(0, ChatMessage(content: content, role: role));
  }
}