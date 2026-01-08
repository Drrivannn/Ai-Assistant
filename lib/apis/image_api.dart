import 'dart:developer';

class ImageAPI {
  static Future<String?> generateImage(String prompt) async {
    try {
      final encodedPrompt = Uri.encodeComponent(prompt);
      final url =
          'https://image.pollinations.ai/prompt/$encodedPrompt?width=1024&height=1024&model=flux&seed=${DateTime.now().millisecondsSinceEpoch}';
      log('Generated URL: $url');
      return url;
    } catch (e) {
      log('generateImage ERROR: $e');
      return null;
    }
  }
}
