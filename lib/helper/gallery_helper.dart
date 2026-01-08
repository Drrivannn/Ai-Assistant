import 'package:flutter/foundation.dart';
import 'package:gal/gal.dart';

class GalleryHelper {
  static Future<bool> saveImage(Uint8List bytes) async {
    try {
      // Gal handles permission requests automatically if needed.
      // It also handles saving byte data directly.

      // Save bytes to gallery
      await Gal.putImageBytes(bytes);

      return true;
    } catch (e) {
      if (e is GalException) {
        debugPrint('Gal Error: ${e.type.message}');
      } else {
        debugPrint('Gallery save error: $e');
      }
      return false;
    }
  }
}
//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