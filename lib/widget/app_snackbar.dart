import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Types of snackbar notifications
enum SnackType { success, error, warning, info }

/// Clean, fast snackbar utility with minimal styling
class AppSnackbar {
  // Track last shown message to prevent duplicates
  static String? _lastMessage;
  static DateTime? _lastMessageTime;
  static const Duration _deduplicationWindow = Duration(seconds: 2);

  /// Show a success snackbar
  static void success(String message, {String? title}) {
    _show(title: title ?? 'Success', message: message, type: SnackType.success);
  }

  /// Show an error snackbar
  static void error(String message, {String? title}) {
    _show(title: title ?? 'Error', message: message, type: SnackType.error);
  }

  /// Show a warning snackbar
  static void warning(String message, {String? title}) {
    _show(title: title ?? 'Warning', message: message, type: SnackType.warning);
  }

  /// Show an info snackbar
  static void info(String message, {String? title}) {
    _show(title: title ?? 'Info', message: message, type: SnackType.info);
  }

  /// Internal method to show snackbar
  static void _show({
    required String title,
    required String message,
    required SnackType type,
  }) {
    // Prevent duplicate messages within the deduplication window
    final now = DateTime.now();
    final messageKey = '$title:$message';

    if (_lastMessage == messageKey && _lastMessageTime != null) {
      if (now.difference(_lastMessageTime!) < _deduplicationWindow) {
        return; // Skip duplicate message
      }
    }

    // Update tracking
    _lastMessage = messageKey;
    _lastMessageTime = now;

    final color = _getColor(type);
    final icon = _getIcon(type);

    final isDarkMode = Get.isDarkMode;
    final backgroundColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final subTextColor = isDarkMode ? Colors.white70 : Colors.black54;
    final borderColor = isDarkMode ? Colors.white10 : Colors.black12;

    Get.snackbar(
      '',
      '',
      snackPosition: SnackPosition.TOP,
      duration: const Duration(milliseconds: 4000),
      animationDuration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: EdgeInsets.zero,
      borderRadius: 16,
      backgroundColor:
          Colors.transparent, // Transparent to use our custom container
      barBlur: 0,
      // Custom content wrapper
      titleText: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Floating Icon
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: TextStyle(
                      fontSize: 14,
                      color: subTextColor,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Close Button
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Get.closeCurrentSnackbar(),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.close_rounded,
                    color: subTextColor.withOpacity(0.5),
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      messageText: const SizedBox.shrink(),
    );
  }

  static Color _getColor(SnackType type) {
    switch (type) {
      case SnackType.success:
        return Colors.green;
      case SnackType.error:
        return Colors.red;
      case SnackType.warning:
        return Colors.orange;
      case SnackType.info:
        return Colors.blue;
    }
  }

  static IconData _getIcon(SnackType type) {
    switch (type) {
      case SnackType.success:
        return Icons.check_circle_rounded;
      case SnackType.error:
        return Icons.error_rounded;
      case SnackType.warning:
        return Icons.warning_rounded;
      case SnackType.info:
        return Icons.info_rounded;
    }
  }
}
