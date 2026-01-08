import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Assuming these are your correct page widgets. Update imports if they live elsewhere.
import 'package:ai_assistant_project/screen/feature/chatbot_featuer.dart';
import 'package:ai_assistant_project/screen/feature/image_feature.dart';

enum HomeType { aiChatBot, aiImage }

extension homeTypeExtension on HomeType {
  //-----get Title------
  String get title => switch (this) {
    HomeType.aiChatBot => "AI ChatBot",
    HomeType.aiImage => "AI Image Generator",
  };

  //-----get Lottie------
  String get lottie => switch (this) {
    HomeType.aiChatBot => "ai_hand_waving.json",
    HomeType.aiImage => "ai_image_generator.json",
  };

  //------for alignment-----
  bool get leftAlign => switch (this) {
    HomeType.aiChatBot => true,
    HomeType.aiImage => false,
  };

  //for padding
  EdgeInsets get padding => switch (this) {
    HomeType.aiChatBot => EdgeInsets.zero,
    HomeType.aiImage => const EdgeInsets.all(20),
  };

  //for padding
  VoidCallback get onTap => switch (this) {
    HomeType.aiChatBot => () => Get.to(() => const ChatBotFeatuer()),
    HomeType.aiImage => () => Get.to(() => const ImageFeature()),
  };

  // --- NEW: Force consistent image size ---

  BoxConstraints get constraints =>
      const BoxConstraints.tightFor(width: 200, height: 200);
}
