import 'dart:convert';
import 'package:ai_assistant_project/apis/image_api.dart';
import 'package:ai_assistant_project/helper/gallery_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ai_assistant_project/widget/app_snackbar.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;

class ImageController extends GetxController {
  final textC = TextEditingController();
  final imageUrl = ''.obs;
  final isLoading = false.obs;
  final isDownloading = false.obs;

  Future<void> generateImage() async {
    if (textC.text.trim().isEmpty) {
      AppSnackbar.error('Please enter a prompt');
      return;
    }

    isLoading.value = true;
    imageUrl.value = ''; // Reset image
    update();

    try {
      final result = await ImageAPI.generateImage(textC.text.trim());

      if (result != null && result.isNotEmpty) {
        imageUrl.value = result;
        // Logic waiting for user to click Download
        AppSnackbar.success('Image generated! Click Download to save.');
      } else {
        AppSnackbar.error('Failed to generate image (Unknown reason).');
      }
    } catch (e) {
      String msg = e.toString();
      if (msg.contains('Exception: ')) {
        msg = msg.replaceAll('Exception: ', '');
      }
      AppSnackbar.error(msg);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> downloadImage() async {
    if (imageUrl.value.isEmpty) return;

    try {
      isDownloading.value = true;
      update();

      AppSnackbar.info('Downloading image...', title: 'Please wait');

      bool saved = false;
      final result = imageUrl.value;

      if (result.startsWith('http')) {
        final response = await http.get(Uri.parse(result));
        if (response.statusCode == 200) {
          saved = await GalleryHelper.saveImage(response.bodyBytes);
        }
      } else if (result.startsWith('data:image')) {
        final base64String = result.split(',').last;
        final bytes = base64Decode(base64String);
        saved = await GalleryHelper.saveImage(bytes);
      }

      if (saved) {
        AppSnackbar.success('Image saved to gallery!');
      } else {
        AppSnackbar.error('Failed to save image to gallery.');
      }
    } catch (e) {
      AppSnackbar.error('Error saving image: $e');
    } finally {
      isDownloading.value = false;
      update();
    }
  }

  Future<void> shareImage() async {
    if (imageUrl.value.isEmpty) return;

    try {
      if (imageUrl.value.startsWith('http')) {
        await Share.share(
          'Check out this AI generated image: ${imageUrl.value}',
          subject: 'AI Generated Image',
        );
      } else {
        // Base64 case
        final bytes = base64Decode(imageUrl.value.split(',').last);
        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/shared_image.png');
        await file.writeAsBytes(bytes);

        await Share.shareXFiles([
          XFile(file.path),
        ], text: 'Check out this AI generated image!');
      }
    } catch (e) {
      AppSnackbar.error('Failed to share image: ${e.toString()}');
    }
  }
}
