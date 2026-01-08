import 'dart:convert';
import 'package:ai_assistant_project/apis/apis.dart';
import 'package:ai_assistant_project/model/message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Controller responsible for managing the ChatBot state and business logic.
/// Handles:
/// - Storing/Loading chat history using SharedPreferences.
/// - Sending user messages to the API.
/// - Managing the list of messages for the UI.
class ChatControllers extends GetxController {
  // --- Controllers for UI Input ---
  final textC = TextEditingController();
  final scrollC = ScrollController();

  // --- Observable State ---
  /// List of messages in the current active chat session.
  final list = <Message>[
    Message(msg: 'Hello, How can I help you?', msgType: MessageType.bot),
  ].obs;

  // Track the ID of the current open chat. Null means a new unsaved chat.
  String? currentChatId;

  // ==========================================
  //      Chat History & Persistence Logic
  // ==========================================

  /// Prepares for a new chat session.
  void createNewChat() {
    currentChatId = null;
    list.clear();
    list.add(
      Message(msg: 'Hello, How can I help you?', msgType: MessageType.bot),
    );
  }

  /// Saves the current status of the chat (message list) to storage.
  /// If [isFirstMessage] is true, it also generates a name.
  Future<void> _saveChat({
    bool isFirstMessage = false,
    String? firstUserMessage,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // If no ID (brand new chat), generate one
      if (currentChatId == null) {
        currentChatId = DateTime.now().millisecondsSinceEpoch.toString();
        // Add to the master list of IDs
        final List<String> keys = prefs.getStringList('chat_history_ids') ?? [];
        if (!keys.contains(currentChatId)) {
          keys.add(currentChatId!);
          await prefs.setStringList('chat_history_ids', keys);
        }
      }

      // Save the message content
      final messagesJson = list.map((e) => e.toJson()).toList();
      await prefs.setString('chat_$currentChatId', jsonEncode(messagesJson));

      // Generate name if it's the first message
      if (isFirstMessage && firstUserMessage != null) {
        // Create a short name from the message (first 30 chars)
        String name = firstUserMessage.trim();
        if (name.length > 30) {
          name = '${name.substring(0, 30)}...';
        }
        await prefs.setString('chat_name_$currentChatId', name);
      }

      debugPrint('Chat saved: $currentChatId');
    } catch (e) {
      debugPrint('Error saving chat: $e');
    }
  }

  /// Loads a specific chat session by its ID.
  Future<void> loadChat(String chatId) async {
    currentChatId = chatId;
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonStr = prefs.getString('chat_$chatId');
      if (jsonStr != null) {
        final List<dynamic> decoded = jsonDecode(jsonStr);
        list.value = decoded.map((e) => Message.fromJson(e)).toList();
      }
    } catch (e) {
      debugPrint('Error loading chat: $e');
    }
  }

  /// Deletes a chat session.
  Future<void> deleteChat(String chatId) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Remove content and name
      await prefs.remove('chat_$chatId');
      await prefs.remove('chat_name_$chatId');

      // Remove from ID list
      final List<String> keys = prefs.getStringList('chat_history_ids') ?? [];
      keys.remove(chatId);
      await prefs.setStringList('chat_history_ids', keys);

      // If we deleted the current open chat, reset to new chat
      if (currentChatId == chatId) {
        createNewChat();
      }
    } catch (e) {
      debugPrint('Error deleting chat: $e');
    }
  }

  /// Retrieves all saved chat IDs, sorted by newest first.
  Future<List<String>> getAllChatIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getStringList('chat_history_ids') ?? [];
      // Sort descending (newest timestamps first)
      keys.sort((a, b) => b.compareTo(a));
      return keys;
    } catch (e) {
      return [];
    }
  }

  // ==========================================
  //          Naming / Renaming Logic
  // ==========================================

  /// Gets the display name for a chat.
  Future<String> getChatName(String chatId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      // Only fallback to date if explicit name AND date-based default is acceptable
      // But we prefer the stored name generated from the first message
      return prefs.getString('chat_name_$chatId') ?? _formatDate(chatId);
    } catch (e) {
      return _formatDate(chatId);
    }
  }

  /// Updates the custom name for a specific chat ID.
  Future<void> renameChat(String chatId, String newName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('chat_name_$chatId', newName);
    } catch (e) {
      debugPrint('Error renaming chat: $e');
    }
  }

  /// Helper to format the timestamp ID into a readable date string.
  String _formatDate(String chatId) {
    try {
      final date = DateTime.fromMillisecondsSinceEpoch(int.parse(chatId));
      return 'Chat ${date.day}/${date.month} ${date.hour}:${date.minute}';
    } catch (_) {
      return 'Chat $chatId';
    }
  }

  // ==========================================
  //           Message Sending Logic
  // ==========================================

  Future<void> askQuestion() async {
    final text = textC.text.trim();
    if (text.isNotEmpty) {
      // 1. Add User Message
      list.add(Message(msg: text, msgType: MessageType.user));

      // Check if this is likely the first user message (list has greeting + user message)
      // or if we started a new chat
      final isFirstMessage = (currentChatId == null);

      // Save state immediately (creates ID if null)
      await _saveChat(isFirstMessage: isFirstMessage, firstUserMessage: text);

      // 2. Add Loading/Placeholder Bot Message
      list.add(Message(msg: '', msgType: MessageType.bot));
      _scrollDown();

      textC.clear();

      // 3. Call AI API
      final res = await APIs.getAnswer(text);

      // 4. Update Bot Message
      list.removeLast(); // Remove placeholder
      list.add(Message(msg: res, msgType: MessageType.bot)); // Add actual

      // Save again with the bot response (no name update needed)
      await _saveChat();

      _scrollDown();
    }
  }

  /// Animates the scroll view to the bottom (latest message).
  void _scrollDown() {
    if (scrollC.hasClients) {
      scrollC.animateTo(
        scrollC.position.maxScrollExtent,
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease,
      );
    }
  }
}
