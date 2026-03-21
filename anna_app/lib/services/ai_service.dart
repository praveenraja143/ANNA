/// 🌐 AI Service — Communicates with ANNA backend server
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';

class AiService {
  static const String _baseUrl = AppConstants.serverBaseUrl;

  /// Send a message to ANNA and get a response
  static Future<Map<String, dynamic>> sendMessage(
    String message, {
    Map<String, dynamic>? context,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/api/chat/send'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'message': message,
              'context': context ?? {},
              'session_id': 'default',
            }),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          'text': 'Boss, server la issue irukku 😅 (${response.statusCode}). Check pannu!',
          'command': null,
        };
      }
    } catch (e) {
      return {
        'text': 'Boss, server connect aagala 😅 Server running ah check pannu!\n\n'
            'Terminal la: cd anna_server && python main.py\n\n'
            'Error: ${e.toString().substring(0, (e.toString().length > 100) ? 100 : e.toString().length)}',
        'command': null,
      };
    }
  }

  /// Check server health
  static Future<bool> checkHealth() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/api/chat/health'))
          .timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  /// Reset conversation
  static Future<void> resetConversation() async {
    try {
      await http.post(Uri.parse('$_baseUrl/api/chat/reset'));
    } catch (_) {
      // Silently fail
    }
  }
}
