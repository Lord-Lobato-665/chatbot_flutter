import '../../core/api_client.dart';
import '../../core/models.dart';

class ChatRepository {
  final ApiClient _apiClient;

  ChatRepository(this._apiClient);

  Future<String> ask(String message) async {
    final List<ChatMessage> history = []; 
    return await _apiClient.postChat(message, []);
  }
}