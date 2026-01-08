import 'dart:developer';

class ImageAPI {
  static Future<String?> generateImage(String prompt) async {
    try {
      // Using Pollinations.ai for free image generation
      // URL format: https://image.pollinations.ai/prompt/{prompt}
      // This returns the image directly, so we can just return the URL
      // optionally we can add seed, width, height params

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
