import 'package:dio/dio.dart';

const String baseUrl = 'http://localhost:8000'; 

class ApiClient {
  final Dio _dio;

  ApiClient()
      : _dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(milliseconds: 10000),
          receiveTimeout: const Duration(milliseconds: 10000),
        ));

  Future<String> postChat(String message, List<dynamic> history) async {
    try {
      final requestBody = {
        "message": message,
        "history": history,
      };

      final response = await _dio.post('/chat', data: requestBody);

      if (response.statusCode == 200) {
        final data = response.data;
        if (data != null && data['answer'] != null) {
          return data['answer'] as String;
        } else {
          throw Exception('Respuesta inválida: no se encontró "answer"');
        }
      } else {
        throw Exception('Error del servidor: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw Exception('Error de conexión. Revisa tu red y la IP del backend.');
      }
      throw Exception('Error de Dio: ${e.message}');
    } catch (e) {
      throw Exception('Ocurrió un error inesperado: $e');
    }
  }
}