import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:ai_assistant_project/helper/global.dart';
import 'package:http/http.dart' as http;

class APIs {
  static Future<String> getAnswer(String question) async {
    try {
      final http.Response res = await http.post(
        Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.authorizationHeader: 'Bearer $apiKey',
          'HTTP-Referer': 'https://ai-assistant.app',
          'X-Title': 'AI Assistant',
        },
        body: jsonEncode({
          "model": "xiaomi/mimo-v2-flash:free",
          "messages": [
            {"role": "user", "content": question},
          ],
          "max_tokens": 300,
        }),
      );

      log('STATUS: ${res.statusCode}');
      log('BODY: ${res.body}');

      // IMPORTANT: status check
      if (res.statusCode != 200) {
        return 'API Error ${res.statusCode}';
      }

      final data = jsonDecode(res.body);
      return data['choices'][0]['message']['content'];
    } catch (e) {
      log('getAnswer ERROR: $e');
      return 'Network error';
    }
  }
}
