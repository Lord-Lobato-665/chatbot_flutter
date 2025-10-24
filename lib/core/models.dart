enum ChatRole {
  user,
  assistant
}

class ChatMessage {
  final String content;
  final ChatRole role;

  ChatMessage({
    required this.content,
    required this.role,
  });
}