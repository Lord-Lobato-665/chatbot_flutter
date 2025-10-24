// lib/core/api_client.dart

import 'package:dio/dio.dart';

const String baseUrl = 'http://localhost:8000'; 

class ApiClient {
  final Dio _dio;

  // Configuramos Dio con la URL base al crear el cliente
  ApiClient()
      : _dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(milliseconds: 10000), // 10 segundos
          receiveTimeout: const Duration(milliseconds: 10000),
        ));

  /// Envía una pregunta al endpoint /chat de la API FastAPI.
  ///
  /// Recibe [message] y una [history] (que la tarea pide enviar vacía).
  /// Retorna el [String] de la respuesta del bot.
  Future<String> postChat(String message, List<dynamic> history) async {
    try {
      // 1. Definimos el cuerpo (body) de la petición POST [cite: 14, 15]
      final requestBody = {
        "message": message,
        "history": history, // Como pide la tarea y tu ejemplo, enviamos '[]'
      };

      // 2. Realizamos la petición POST a /chat
      final response = await _dio.post('/chat', data: requestBody);

      // 3. Verificamos que la respuesta sea exitosa (código 200)
      if (response.statusCode == 200) {
        // 4. Extraemos y retornamos el campo "answer" del JSON de respuesta
        final data = response.data;
        if (data != null && data['answer'] != null) {
          return data['answer'] as String;
        } else {
          throw Exception('Respuesta inválida: no se encontró "answer"');
        }
      } else {
        // Si el servidor responde con un error (ej. 404, 500)
        throw Exception('Error del servidor: ${response.statusCode}');
      }
    } on DioException catch (e) {
      // 5. Manejamos errores específicos de Dio (ej. sin conexión, timeout) [cite: 21]
      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw Exception('Error de conexión. Revisa tu red y la IP del backend.');
      }
      throw Exception('Error de Dio: ${e.message}');
    } catch (e) {
      // 6. Manejamos cualquier otro error inesperado
      throw Exception('Ocurrió un error inesperado: $e');
    }
  }
}